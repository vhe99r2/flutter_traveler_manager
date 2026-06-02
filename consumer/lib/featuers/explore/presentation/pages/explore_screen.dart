import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:permission_handler/permission_handler.dart' as AppSettings;
import 'package:tmo/core/extension/map_utlils.dart';
import 'package:tmo/core/services/notification_click_service.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_preview_modal_free.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../data/models/ticket_invite_response.dart';
import '../../data/models/tmo_site_near_by_items.dart';
import '../../domain/use_cases/check_payment_status_usecase.dart';
import '../../domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../bloc/bottom_sheet/traveller_dialog_bloc.dart';
// import '../widgets/custom_marker.dart';
import '../widgets/property_list_modal.dart';
import '../widgets/scanner/scanner_check_invitations_direction.dart';
import '../widgets/scanner/scanner_how_many_travelers.dart';
import '../widgets/site_preview_modal.dart';
import '../widgets/widget_to_map_icon.dart';

/// Top-level function — required by [compute] so it can run in a background isolate.
/// Only uses pure Dart (HttpClient); no dart:ui calls allowed in isolates.
Future<Uint8List?> _fetchImageBytesIsolate(String url) async {
  if (url.isEmpty) return null;
  try {
    if (url.toLowerCase().endsWith('.glb')) {
      // Cannot load assets in an isolate; return null and let main thread handle it
      return null;
    }
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    if (response.statusCode != 200) return null;
    final bytes = await response.fold<List<int>>([], (acc, chunk) => acc..addAll(chunk));
    client.close();
    return Uint8List.fromList(bytes);
  } catch (e) {
    return null;
  }
}

class ExploreScreen extends StatefulWidget {
  static const String name = "Explore";

  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _HomeViewState();
}

class _HomeViewState extends State<ExploreScreen> with WidgetsBindingObserver {
  GoogleMapController? mapController;
  LatLng? _center= null;
  Position? _currentRegionalPosition;
  List<Marker> markerList = <Marker>[];
  List<TmoSiteNearByItems> dataList = [];
  Timer? _debounce;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  final TextEditingController _searchController = TextEditingController();
  final _debouncer = Debouncer(milliseconds: 1000);
  String tmoSitesAvailable = "label_no_site_found_this_area".tr();
  bool isSearch = false;
  int countOfSite = 0;
  bool _regionalNotificationServiceActive = false;
  final DraggableScrollableController sheetController = DraggableScrollableController();
  final FocusNode searchFocusNode = FocusNode();
  bool _isSearchFocused = false;
  bool locationPermission = false;
  bool isClickForLocationSetting = false;
  NativeAd? _nativeAd;
  bool _isNativeAdLoaded = false;
  bool _isUserLoggedIn = false;
  String? userEmail;
  int? siteTicketId;
  bool isRegionalSiteList = false;
  bool isRegionalNotification = false;
  bool _handledDeepLink = false;
  String? _lastSiteId;
  String? _lastTicketId;
  Uint8List? _circleIconBytes;
  
  // Pagination state
  int _currentPage = 1;
  int _totalPages = 1;
  bool _isMoreLoading = false;
  bool _isCustomBottomSheetOpen = false;

  // Debug flag for ads testing
  bool _showAdsForDebug = true; // ✅ Set to true to always show ads for debugging

  Stream<Position>? _positionStream;

  final NotificationClickService notificationClickService=GetIt.instance.get<NotificationClickService>();

  @override
  void initState() {
    super.initState();

    // LocationService().initialize();

    _getUserLocation();
    _loadUserEmail();
    searchFocusNode.addListener(_onFocusChange);
    WidgetsBinding.instance.addObserver(this);
    // _loadBannerAd();
  _checkLoginStatusAndLoadAd();
    print("Explore initState called");

    final route = GetIt.instance<GoRouter>();
    final siteId = route.routerDelegate.currentConfiguration.uri.queryParameters['siteId'];
    final ticketId = route.routerDelegate.currentConfiguration.uri.queryParameters['ticketId'];
    final source = route.routerDelegate.currentConfiguration.uri.queryParameters['source'];
    final userType = route.routerDelegate.currentConfiguration.uri.queryParameters['userType'];

    if (siteId != null && ticketId != null) {
      _handleDeeplink(siteId, ticketId, source ?? "", userType ?? "");
    }

  }

  void _checkLoginStatusAndLoadAd() {
    _isUserLoggedIn = context.read<BottomNavigationBloc>().isLoginSuccess;
    final shouldShow = context.read<BottomNavigationBloc>().shouldShowAd;

    if (_isUserLoggedIn && shouldShow) {
      _loadNativeAd();
      // Reset the flag after loading ad
      context.read<BottomNavigationBloc>().shouldShowAd = false;
    }
  }

  void _loadUserEmail() async {
    userEmail = await UserPreferences.getUserEmail();
    if (mounted) {
      setState(() {});
    }
  }

  void _loadNativeAd() {
    _nativeAd?.dispose();
    _isNativeAdLoaded = false;

    print("🔴 DEBUG: Starting to load native ad...");

    _nativeAd = NativeAd(
      adUnitId: 'ca-app-pub-3940256099942544/8269080288', // Production native ad unit ID
      request: AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (Ad ad) {
          print("✅ DEBUG: Native ad loaded successfully!");
          setState(() {
            _isNativeAdLoaded = true;
          });
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          print("❌ DEBUG: Ad failed to load - Error: ${error.message}");
          ad.dispose();
          setState(() {
            _isNativeAdLoaded = false;
          });
        },
      ),
      nativeTemplateStyle: NativeTemplateStyle(
        // Customize the template as needed
        templateType: TemplateType.medium,
        mainBackgroundColor: Colors.white,
      ),
    )..load();
  }

  void _disposeNativeAd() {
    _nativeAd?.dispose();
    _nativeAd = null;
    setState(() {
      _isNativeAdLoaded = false;
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Re-check permission when the app comes back to the foreground
      if (isClickForLocationSetting) {
        _getUserLocation();
      }
      isClickForLocationSetting = false;
      if (context.read<ExploreBloc>().isPaymentRefresh) {
        context.read<ExploreBloc>().add(FetchCurrentLocationEvent());
        context.read<ExploreBloc>().isPaymentRefresh = false;
      }
    } else {
      print("State is $state");
    }
  }

  @override
  void didUpdateWidget(covariant ExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("Change screen--------------------------------------");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final uri = GoRouterState.of(context).uri;
    final siteId = uri.queryParameters['siteId'];
    final ticketId = uri.queryParameters['ticketId'];
    final source = uri.queryParameters['source'];
    final userType = uri.queryParameters['userType'];
    if (siteId != null) {
      _handleDeeplink(siteId, ticketId ?? "0",source ?? "", userType ?? "");
    }
  }

  void _handleDeeplink(String siteId, String ticketId,String source,String userType) {
    // Prevent duplicate handling of the same deeplink parameters
    if (_handledDeepLink) {
      return;
    }

    _lastSiteId = siteId;
    _lastTicketId = ticketId;
    _handledDeepLink = true;
    siteTicketId = int.tryParse(ticketId);

    print("Handling Deep link: siteId=$siteId, ticketId=$ticketId  source=$source");

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        // Clear deep link from the router state so normal widget rebuilds won't re-trigger it.
        context.replace('/explore');
      }

      if (ticketId == "0") {
        isRegionalNotification = true;
        if (notificationClickService.isNotificationClick == null) {
          print("Ticketid ---${ticketId}");
          context.read<ExploreBloc>().add(GetSitePreviewByDeeplinkEvent(siteId: siteId, ticketId: ticketId, source: source,userType: userType));
        } else {
          isRegionalNotification = false;
          context.read<ExploreBloc>().add(GetSitePreviewByDeeplinkEvent(siteId: siteId, ticketId: ticketId, source: source,userType: userType));
        }
      } else {
        if (notificationClickService.isNotificationClick == null || (notificationClickService.isNotificationClick ?? false)) {
          context.read<ExploreBloc>().add(GetSitePreviewByDeeplinkEvent(siteId: siteId, ticketId: ticketId, source: source, userType: userType));
        }
      }
    });
  }


  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }
  _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Re-verify after a short delay to prevent transient UI flash
      await Future.delayed(const Duration(milliseconds: 300));
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          setState(() {
            locationPermission = false;
          });
        }
        isClickForLocationSetting = true;
       // context.read<ExploreBloc>().add(GetDefaultLocation());
        return;
      }
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        setState(() {
          locationPermission = false;
        });
        return;
      }
    }
    locationPermission = true;
    context.read<ExploreBloc>().add(FetchCurrentLocationEvent());
   // context.read<ExploreBloc>().add(CheckBackgroundServiceRunningEvent());
  }


  void checkRegionalSite(LatLng position,bool isNotification) {
   // context.read<ExploreBloc>().add(CheckForRegionalSites(position,isNotification));
  }


  void stratLocationTracking(){
   // context.read<ExploreBloc>().add(StartLocationTracking());
  }

  Future<bool> _checkLocationPermissionForSearch() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Show dialog to enable location services
      // locationEnableSettingDialog(context, () async {
      //   context.pop();
      //   await Geolocator.openLocationSettings();
      // });
      return false;
    }

    // Check location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Show snackbar or dialog about permission being denied
        showSnackBar(context, "Location permission is required for search");
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Show dialog to go to app settings
      _showPermissionDeniedDialog();
      return false;
    }

    // If we don't have current location, get it
   // if (_center == null) {
      try {
        Position position = await Geolocator.getCurrentPosition();
        setState(() {
          _center = LatLng(position.latitude, position.longitude);
          locationPermission = true;
        });
      } catch (e) {
        showSnackBar(context, "Unable to get current location");
        return false;
      }
   // }

    return true;
  }

  void _showPermissionDeniedDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text("label_location_service_disabled".tr()),
        content: Text("label_location_service_are_disabled_please_enable_services".tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            onPressed: () {
              context.pop();
            },
            child: Text("dialog_btn_cancel".tr()),
          ),
          CupertinoDialogAction(
            onPressed: () {
              context.pop();
              Geolocator.openAppSettings();
            },
            child: Text("label_open_setting".tr()),
          ),
        ],
      ),
    );
  }

  _searchTomSites(String searchKey) {
    print(searchKey);

    _debouncer.run(() {
      if (searchKey.length > 1) {
        context.read<ExploreBloc>().add(SearchSitesByPhotoAlbumNameEvent(
            SearchByPhotoAlbumNameParams(
                latitude: _center!.latitude,
                longitude: _center!.longitude,
                search: searchKey)));
      } else if (searchKey != null && searchKey.isEmpty) {
        context.read<ExploreBloc>().add(GetNearBySitesEvent(
            NearBySitesParams(
                latitude: _center!.latitude,
                longitude: _center!.longitude,
                radius: 12,
                limit: 10),
            true));
      }
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  locationEnableSettingDialog(BuildContext context, VoidCallback onUpdate) {
    return showCupertinoDialog(
      context: context,
      barrierDismissible: false, // <--- For clarity, but showCupertinoDialog is non-dismissible by default
      builder: (context) => WillPopScope(
        onWillPop: () async => false, // disable back button
        child: CupertinoAlertDialog(
          title: Text("label_location_service_disabled".tr()),
          content: Text("label_location_service_are_disabled_please_enable_services".tr()),
          actions: <Widget>[
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                onUpdate(); // trigger callback
                context.pop();
              },
              child: Text("label_open_setting".tr()),
            ),
          ],
        ),
      ),
    );
  }
  void addMarker(List<TmoSiteNearByItems> markerLatLng) async {
    markerList.clear();

    // 1. Show default markers immediately so the map isn't empty
    final BitmapDescriptor defaultIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/icons/location_circle.png',
    );

    // Pre-load circle bytes if not already loaded
    try {
      if (_circleIconBytes == null) {
        final ByteData data = await rootBundle.load('assets/icons/location_circle.png');
        _circleIconBytes = data.buffer.asUint8List();
      }
    } catch (e) {
      debugPrint("Error loading circle icon bytes: $e");
    }

    final List<Marker> newMarkers = markerLatLng.map((locationItem) {
      final markerId = MarkerId(locationItem.tmoSiteId.toString());
      final LatLng position = LatLng(
        locationItem.latitude != null ? double.parse(locationItem.latitude!) : 0.0,
        locationItem.longitude != null ? double.parse(locationItem.longitude!) : 0.0,
      );
      return Marker(
        markerId: markerId,
        position: position,
        icon: defaultIcon,
        onTap: () => _handleMarkerTap(locationItem),
      );
    }).toList();

    if (!mounted) return;
    setState(() {
      markerList = newMarkers;
    });

    // 2. Fetch ALL images in parallel via background isolates
    final List<Future<Uint8List?>> fetchFutures = markerLatLng
        .map((item) => compute(_fetchImageBytesIsolate, item.imageLink ?? ""))
        .toList();

    final List<Uint8List?> fetchedBytes = await Future.wait(fetchFutures);

    if (!mounted) return;

    // 3. Draw custom markers on the main thread (dart:ui requirement) and update map
    final Uint8List? circleBytes = _circleIconBytes;
    if (circleBytes == null) {
      context.read<ExploreBloc>().add(AddMarkerBoundEvent(markerLatLng, _center!, isSearch));
      return;
    }

    for (int i = 0; i < markerLatLng.length; i++) {
      if (!mounted) return;
      final locationItem = markerLatLng[i];
      final profileIconBytes = fetchedBytes[i];
      if (profileIconBytes == null) continue;

      final markerId = MarkerId(locationItem.tmoSiteId.toString());
      final LatLng position = LatLng(
        locationItem.latitude != null ? double.parse(locationItem.latitude!) : 0.0,
        locationItem.longitude != null ? double.parse(locationItem.longitude!) : 0.0,
      );

      try {
        final BitmapDescriptor customIcon = await drawCanvasMarker(
          profileImageBytes: profileIconBytes,
          circleIconBytes: circleBytes,
          size: const Size(120, 120),
          profileSize: const Size(100, 60),
        );

        if (!mounted) return;
        setState(() {
          final int index = markerList.indexWhere((m) => m.markerId == markerId);
          if (index != -1) {
            markerList[index] = Marker(
              markerId: markerId,
              position: position,
              icon: customIcon,
              onTap: () => _handleMarkerTap(locationItem),
            );
          }
        });
      } catch (e) {
        debugPrint("Error replacing custom marker: $e");
      }
    }

    if (mounted) {
      context.read<ExploreBloc>().add(AddMarkerBoundEvent(markerLatLng, _center!, isSearch));
    }
  }

  void _handleMarkerTap(TmoSiteNearByItems locationItem) {
    _isUserLoggedIn = context.read<BottomNavigationBloc>().isLoginSuccess;
    if (_isUserLoggedIn) {
      context.read<ExploreBloc>().add(CheckPaymentStatusEvent(
          CheckPaymentStatusParams(siteId: locationItem.tmoSiteId ?? 0),
          locationItem));
    } else {
      showModalBottomSheet(
        context: context,
        elevation: 4.0,
        useRootNavigator: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),
        ),
        builder: (context) => SitePreviewModal(data: locationItem, latlng: _center),
      );
    }
  }

  void _handleLoginStatusChange(bool isLoggedIn) {
    if (isLoggedIn != _isUserLoggedIn) {
      _isUserLoggedIn = isLoggedIn;

      if (_isUserLoggedIn) {
        _loadNativeAd();
      } else {
        _disposeNativeAd();
      }
    }
    _loadUserEmail();
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<ExploreBloc, ExploreState>(
      listener: (context, state) async {
        if (state is LoadingState) {
          if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
        } else if (state is FetchCurrentLocationState) {
          EasyLoading.dismiss();
          setState(() {
            _center = LatLng(state.currentPosition.latitude, state.currentPosition.longitude);
            // Redundant fetch trigger removed here because ExploreBloc already handles GetNearBySitesEvent 
            // automatically after FetchCurrentLocationState is processed in the bloc layer.
          });
        } else if (state is PaginationLoadingState) {
          setState(() {
            _isMoreLoading = true;
          });
        } else if (state is GetNearBySitesSuccessState) {
          EasyLoading.dismiss();
          setState(() {
            _isMoreLoading = false;
            if (state.meta != null) {
              _currentPage = state.meta!.currentPage ?? 1;
              _totalPages = state.meta!.totalPages ?? 1;
            }

            if (state.nearbyLocation.isNotEmpty) {
              // Reset list for Page 1, append for Page 2+
              if (_currentPage == 1) {
                dataList.clear();
                markerList.clear();
              }

              dataList.addAll(state.nearbyLocation);
              countOfSite = state.meta?.totalItems ?? dataList.length;
              tmoSitesAvailable = "label_exploer_sites_in_area".tr(args: ["$countOfSite"]);
              isSearch = false;
              addMarker(dataList); // Update all markers
            } else if (_currentPage == 1) {
              countOfSite = 0;
              tmoSitesAvailable = "label_no_site_found_this_area".tr();
            }
          });
        } else if (state is GetDefaultLocationSuccessState) {
          EasyLoading.dismiss();
          if(state.response.latitude!=null&&state.response.latitude!=null){
            setState(() {
              _center=LatLng(state.response.latitude?.toDouble()??0.0, state.response.longitude?.toDouble()??0.0);
            });
            mapController?.animateCamera(
              CameraUpdate.newLatLngZoom(_center!, 5.0),
            );
          }
        } else if (state is FreeSiteState) {
          EasyLoading.dismiss();
          // Directly show preview for free sites
          showModalBottomSheet(
            context: context,
            elevation: 4.0,
            useRootNavigator: true,
              enableDrag: false,
              isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            builder: (context) => BlocProvider<TravellerDialogBloc>(
                create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
                child: FractionallySizedBox(
                  heightFactor: 0.68, // ✅ 90% of the screen height
                  child: SitePreviewModalFree(data: state.item, latlng: _center),
                )
            )
          );
        }else if(state is GetSitePreviewByDeeplinkState){
          EasyLoading.dismiss();
          print("Site Item data --->${state.site.photoAlbumName} ");
          if (mounted) {
            setState(() {
              _handledDeepLink = false; // Reset to allow subsequent clicks
            });
          }
          
          if( state.ticketId!=0){
            showModalBottomSheet(
              context: context,
              elevation: 4.0,
              useRootNavigator: true,
              isDismissible: false,
              enableDrag: false,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18)),
              ),
              builder: (context) => SitePreviewModal(data: state.site, latlng: _center,ticketId: state.ticketId),
            );
          }else{
            _isUserLoggedIn = context.read<BottomNavigationBloc>().isLoginSuccess;
            if (_isUserLoggedIn) {
              context.read<ExploreBloc>().add(
                  CheckPaymentStatusEvent(
                      CheckPaymentStatusParams(
                          siteId: state.site.tmoSiteId ?? 0),
                      state.site));
            } else {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                ),
                builder: (context) =>
                    SitePreviewModal(data: state.site, latlng: _center),
              );
            }

          }


        }
        else if (state is GetSearchSitesSuccessState) {
          EasyLoading.dismiss();
          setState(() {
            markerList.clear();
            if (state.nearbyLocation.isNotEmpty) {
              tmoSitesAvailable = "label_exploer_sites_in_area".tr(args: ["${state.nearbyLocation.length}"]);
              countOfSite=state.nearbyLocation.length;
              isSearch = true;
              addMarker(state.nearbyLocation);
              dataList.clear();
              dataList.addAll(state.nearbyLocation);
            } else {
              tmoSitesAvailable = "label_no_site_found_this_area".tr();
              countOfSite=0;
              dataList.clear();
            }
          });
        } else if (state is UpdatePaymentStatusState) {
          setState(() {
            final index = dataList.indexWhere((item) => item.tmoSiteId == state.siteId);
            if (index != -1) {
              dataList[index].paymentStatus = 1;
              print("Update payment status-------->>");
            }
          });
        } else if (state is CheckPaymentStatusState) {
          EasyLoading.dismiss();
          final item = state.item;
          final sitePaymentStatus = item.paymentStatus == 1;
          bool isPaid = state.response.data?.paymentStatus == 'success';
          final TicketInviteData? paymentData = state.response.data;
          print("paymentData ${paymentData?.id}");
          if (isPaid) {
            if (!_isCustomBottomSheetOpen) {
              showCustomModalBottomSheet(
                context,
                BlocProvider<TravellerDialogBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: ScannerCheckInvitationsDirection(
                    data: item,
                    otherData: [
                      {"adult": paymentData?.adults.toString() ?? "0"},
                      {"children": paymentData?.childrens.toString() ?? "0"},
                      {"experienceType": paymentData?.type ?? ""},
                      {"language": paymentData?.siteLanguage.toString() ?? "1"},
                      {"ticketId": paymentData?.id.toString() ?? ""}
                    ],
                    userEmail: userEmail ?? "",
                  ),
                ),
              );
            }
          } else {
            if (sitePaymentStatus) {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                isDismissible: false,
                enableDrag: false,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18)),
                ),
                builder: (context) =>
                    SitePreviewModal(data: item, latlng: _center),
              );
            } else {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                isDismissible: false,
                enableDrag: false,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18)),
                ),
                  builder: (context) => BlocProvider<TravellerDialogBloc>(
                    create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
                    child: FractionallySizedBox(
                  heightFactor: 0.7, // ✅ 90% of the screen height
                  child: ScannerHowManyTravelers(
                    data: item,
                    userEmail: userEmail,
                  ),
                )
                  ),
              );
            }
          }
        } else if (state is DataFetchFail) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            print("ExceptionFailure---> ${state.failure.props.first.toString()}");
            showSnackBar(context, state.failure.props.first.toString());
           //showSnackBar(context, "Something went wrong");
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "No Internet Available, Please check your internet connection");
          } else if (state.failure is ServerFailure) {
            showSnackBar(context, "Permission Denied");
          }
        } else if (state is AddMarkerLatLngBoundState) {
          EasyLoading.dismiss();
          mapController?.animateCamera(CameraUpdate.newLatLngBounds(state.latLngBounds, 60));
        } else if (state is RouteLoaded) {
          setState(() {
            polylines.clear();
            polylineCoordinates.clear();
            List<PointLatLng> result = polylinePoints.decodePolyline(state.shortestRoute);
            if (result.isNotEmpty) {
              for (var point in result) {
                polylineCoordinates.add(LatLng(point.latitude, point.longitude));
              }
              PolylineId id = const PolylineId("poly");
              Polyline polyline = Polyline(
                  polylineId: id,
                  color: kLightPrimaryColor,
                  points: polylineCoordinates);
              polylines[id] = polyline;
            }
          });
        } else if (state is OnAddTapMarker) {
          setState(() {
            markerList.add(state.marker);
          });
        }
      },
      builder: (context, state) {
        // Builder is now PURE - no setState, no EasyLoading.show, no data modification.
        return BlocListener<BottomNavigationBloc, BottomNavigationState>(
          listener: (context, bottomNavState) {
            if (bottomNavState is UserLoginSuccessState || bottomNavState is AfterLoginState) {
              _handleLoginStatusChange(true);
            } else if (bottomNavState is AfterLogOutState) {
              _handleLoginStatusChange(false);
            } else if (bottomNavState is ShowAdAfterDoneState) {
              if (_isUserLoggedIn) {
                _loadNativeAd();
              }
            } else if (bottomNavState is DashboardUserLoggedFail) {
              _handleLoginStatusChange(false);
            } else if (bottomNavState is RefreshExploreState) {
              context.read<ExploreBloc>().add(RefreshExploreDataEvent());
            }
          },
          child: mainUi(context),
        );
      },
    );
  }
  Widget mainUi(BuildContext context) {
    return Scaffold(
      body:  SizedBox(
        height: double.infinity,
        child: Stack(children: [
        if(_center!=null)  GoogleMap(
              myLocationEnabled: true,
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              style: MapUtils.mapStyleWhite,
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: _center!,
                zoom: 5.0,
              ),
              markers: markerList.toSet()),
          if (_isNativeAdLoaded && (_showAdsForDebug || (_isUserLoggedIn && context.read<BottomNavigationBloc>().shouldShowAd)))
            Positioned(
              top: MediaQuery.of(context).size.height * 0.04,
              left: 0,
              right: 0,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.5,
                child: Container(
                  color: Colors.white,
                  child: Stack(
                    children: [
                      AdWidget(ad: _nativeAd!),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () {
                            _disposeNativeAd();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black54,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          DraggableScrollableSheet(
              key: const Key('explore_draggable_sheet'),
              initialChildSize: 0.24,
              minChildSize: 0.24,
              maxChildSize: .90,
              controller: sheetController,
              builder: (BuildContext context, scrollController) {
                return PropertyListModal(
                  controller: scrollController,
                  searchController: _searchController,
                  tmoSitesAvailable: tmoSitesAvailable,
                  countOfSite: countOfSite,
                  userEmail: userEmail,
                  isMoreLoading: _isMoreLoading,
                  onLoadMore: _onLoadMore,
                  searchedString: (searchKey) {
                    searchSiteByName(searchKey);
                  },
                  searchFocusNode: searchFocusNode,
                  emptySearchString: () {
                    setState(() {
                      _currentPage = 1;
                    });
                    context.read<ExploreBloc>().add(GetNearBySitesEvent(
                        NearBySitesParams(
                            latitude: _center!.latitude,
                            longitude: _center!.longitude,
                            radius: 12,
                            page: 1,
                            limit: 10),
                        true));
                  },
                  indexClicked: (item) {
                    print("paymentStatus ${item.paymentStatus}");
                    _isUserLoggedIn = context.read<BottomNavigationBloc>().isLoginSuccess;
                    if (_isUserLoggedIn) {

                      print("Free check --${item.isFree}");
                      context.read<ExploreBloc>().add(
                          CheckPaymentStatusEvent(
                              CheckPaymentStatusParams(
                                  siteId: item.tmoSiteId ?? 0),
                              item));
                    } else {
                      showModalBottomSheet(
                        context: context,
                        elevation: 4.0,
                        useRootNavigator: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(18),
                            topRight: Radius.circular(18),
                          ),
                        ),
                        builder: (context) =>
                            SitePreviewModal(data: item, latlng: _center),
                      );
                    }
                  },
                  list: dataList,
                );
              }),
          if (!locationPermission)
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 10,
              right: 10,
              child: _buildLocationWarningBanner(),
            ),
        ]),
      ),
    );
  }

  Widget _buildLocationWarningBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_off, color: Colors.redAccent, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "label_location_service_disabled".tr(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "alt_msg_permission_your_app_setting".tr(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () {
              isClickForLocationSetting = true;
              AppSettings.openAppSettings();
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "label_open_setting".tr(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
//work on the fixes on the video player in the video list
  //
  centerLocationPermission() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.location_off,
            size: 100,
            color: Colors.grey,
          ),
          const SizedBox(height: 20),
          Text(
            "alt_msg_location_permission_required".tr(),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "alt_msg_permission_your_app_setting".tr(),
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              isClickForLocationSetting = true;
              AppSettings.openAppSettings();

              // await Geolocator.openLocationSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
            child: Text(
              "alt_msg_location_permission_goto_settings".tr(),
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // _stopRegionalNotificationService();
    _nativeAd?.dispose();
    searchFocusNode.removeListener(_onFocusChange);
    searchFocusNode.dispose();
    sheetController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    EasyLoading.dismiss();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isSearchFocused = searchFocusNode.hasFocus;
    });
    if (_isSearchFocused) {
      sheetController.animateTo(
        0.5, // 35 percent of screen height
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      sheetController.animateTo(
        0.24, // Initial child size
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void showCustomModalBottomSheet(BuildContext context, Widget child) async {
    if (_isCustomBottomSheetOpen) return;
    _isCustomBottomSheetOpen = true;
    await showGeneralDialog(
      context: context,
      barrierLabel: "label_barrier".tr(),
      barrierDismissible: false,
      useRootNavigator: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: child,
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0), // Start from right
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
    _isCustomBottomSheetOpen = false;
  }

  void _onLoadMore() {
    if (_currentPage < _totalPages && !_isMoreLoading) {
      context.read<ExploreBloc>().add(LoadMoreNearBySitesEvent(
          NearBySitesParams(
              latitude: _center!.latitude,
              longitude: _center!.longitude,
              radius: 12,
              page: _currentPage + 1,
              limit: 10)));
    }
  }

  void searchSiteByName(String searchKey) async {
    bool hasPermission = await _checkLocationPermissionForSearch();

    if (!hasPermission) {
      _searchController.clear();
      showSnackBar(context, "Location access is required.");
      return;
    }

    // Proceed with search if permission is granted
    context.read<ExploreBloc>().add(SearchSitesByPhotoAlbumNameEvent(
        SearchByPhotoAlbumNameParams(
            latitude: _center!.latitude,
            longitude: _center!.longitude,
            search: searchKey)));
  }

  void fetchData() {
    context.read<ExploreBloc>().add(GetNearBySitesEvent(
        NearBySitesParams(
            latitude: _center!.latitude,
            longitude: _center!.longitude,
            radius: 12,
            limit: 10),
        false));
  }


  Future<void> zoomToFitBounds(LatLngBounds bounds) async {

    await mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 60), // 80 = padding
    );
  }


}

