import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo_institution/features/explore/domain/use_cases/search_by_photo_album_name_usecase.dart';
import 'package:tmo_institution/features/explore/presentation/widgets/property_list_modal.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/locationService.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../core/util/map_utils.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_detail_screen.dart';
import '../../../signin/presentation/pages/signin_screen.dart';
import '../../../sites/site_create/presentation/pages/site_create_screen.dart';
import '../../data/models/near_by_location_response.dart';
import '../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../bloc/explore_bloc.dart';
import '../widgets/custom_marker.dart';
import '../widgets/site_preview_modal.dart';
import '../widgets/widget_to_map_icon.dart';

class ExploreScreen extends StatefulWidget {
  static const String name = "Explore";

  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _HomeViewState();
}

class _HomeViewState extends State<ExploreScreen> with WidgetsBindingObserver {
  GoogleMapController? mapController;
  LatLng? _center;
  Position? _currentPosition;
  List<Marker> markerList = <Marker>[];
  List<TmoSiteNearByItems> dataList = [];

  final TextEditingController _searchController = TextEditingController();
  final _debouncer = Debouncer(milliseconds: 1000);
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  String tmoSitesAvailable = "";
  bool isSearch = false;
  final DraggableScrollableController sheetController = DraggableScrollableController();
  bool _checkingPermission = false;
  final FocusNode searchFocusNode = FocusNode();
  bool _isSearchFocused = false;
  bool locationPermission = true;
  bool isClickForLocationSetting = false;
  bool isUserLoggedIn = false;
  final LatLngBounds worldBounds = LatLngBounds(
    southwest: const LatLng(-85, -180),
    northeast: const LatLng(85, 180),
  );

  @override
  void initState() {
    super.initState();
    context.read<ExploreBloc>().add(ExploreCheckUserLoginEvent());
    // LocationService().initialize();
    // _getUserLocation();
    // LocationService().initialize(); // call it only once
    // _getUserLocation();
    searchFocusNode.addListener(_onFocusChange);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    EasyLoading.dismiss();
    print("Login----> and tab change");
    context.read<ExploreBloc>().add(ExploreCheckUserLoginEvent());
  }

  @override
  void didUpdateWidget(covariant ExploreScreen oldWidget) {
    // TODO: implement didUpdateWidget

    super.didUpdateWidget(oldWidget);
    print("Login----> didUpdateWidget and tab change");
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(worldBounds, 10),
    );
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && isClickForLocationSetting) {
      // User returned from settings, check location permission again
      print("App resumed from settings, checking location permission");
      isClickForLocationSetting = false;
      _checkLocationAfterSettings();
    }
  }
  Future<void> _checkLocationAfterSettings() async {
    try {
      // Small delay to ensure system has updated permission status
      await Future.delayed(const Duration(milliseconds: 500));

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return; // Location service still disabled
      }

      // Check location permission status
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        // Permission granted, update UI and get location
        setState(() {
          locationPermission = true;
        });

        if (isUserLoggedIn) {
          fetchLocationCall();
        }
      }
    } catch (e) {
      debugPrint('Error checking location after settings: $e');
    }
  }
  _getUserLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        isClickForLocationSetting = true;

        // Show custom dialog to enable location services
        await locationEnableSettingDialog(
            context, () async {
              if(mounted){
                context.pop();
              }
              await Geolocator.openLocationSettings();
            },
                () {
              // User cancelled - continue without location
              setState(() {
                locationPermission = false;
                isClickForLocationSetting = false;
                _center = null;
              });
            }
        );
        return;
      }

      // Check location permission status
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {

        // Request permission if not granted
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
          setState(() {
            locationPermission = false;
            _center = null;
          });
          return;
        }
      }

      // If we get here, permissions are granted
      setState(() {
        locationPermission = true;
      });

      // Fetch current location
      // context.read<ExploreBloc>().add(FetchCurrentLocationEvent());
      if (isUserLoggedIn) {
        fetchLocationCall();
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
      setState(() {
        locationPermission = false;
        _center = null;
      });
    } finally {
      _checkingPermission = false;
    }
  }

  Future<LatLngBounds> computeBounds(List<NearByLocationData> list) async {
    var firstLatLng = list.first;
    var south = firstLatLng.latitude,
        north = firstLatLng.latitude,
        west = firstLatLng.longitude,
        east = firstLatLng.longitude;

    for (var i = 1; i < list.length; i++) {
      var latlng = list[i];
      south = min(south!, latlng.latitude!);
      north = max(north!, latlng.latitude!);
      west = min(west!, latlng.longitude!);
      east = max(east!, latlng.longitude!);
    }
    return LatLngBounds(
        southwest: LatLng(south!, west!), northeast: LatLng(north!, east!));
  }

  void addMarker(List<TmoSiteNearByItems> markerLatLng) async {
    markerList.clear();

    final BitmapDescriptor defaultIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/icons/location_pin.png',
    );

    for (final locationItem in markerLatLng) {
      final markerId = MarkerId(locationItem.tmoSiteId.toString());
      final LatLng position = LatLng(
        locationItem.latitude != null
            ? double.parse(locationItem.latitude!)
            : 0.0,
        locationItem.longitude != null
            ? double.parse(locationItem.longitude!)
            : 0.0,
      );

      // Step 1: Add default marker immediately
      final defaultMarker = Marker(
        markerId: markerId,
        position: position,
        icon: defaultIcon,
        onTap: () {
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
        },
      );

      markerList.add(defaultMarker);

      // Step 2: Load the network image in background
      _replaceWithCustomMarker(locationItem, markerId, position);
    }
    if (mounted) {
      setState(() {}); // Trigger re-render with all default markers at once
    }

    context
        .read<ExploreBloc>()
        .add(AddMarkerBoundEvent(markerLatLng, _center!, isSearch));
  }

  void _replaceWithCustomMarker(
      TmoSiteNearByItems locationItem, MarkerId markerId, LatLng position) async {
    final Uint8List? markerIcon =
    await _getBytesFromUrl(locationItem.imageLink ?? "", 100);

    if (markerIcon == null) return;

    final Marker updatedMarker = Marker(
      markerId: markerId,
      position: position,
      icon: await CustomMarker(imagePath: markerIcon).toBitmapDescriptor(
          logicalSize: const Size(30, 30), imageSize: const Size(60, 60), waitToRender: const Duration(milliseconds: 100)),
      onTap: () {
        showModalBottomSheet(
          context: context,
          elevation: 4.0,
          useRootNavigator: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18)),
          ),
          builder: (context) =>
              SitePreviewModal(data: locationItem, latlng: _center),
        );
      },
    );

    // Replace marker in the list
    final int index =
    markerList.indexWhere((marker) => marker.markerId == markerId);
    if (index != -1) {
      markerList[index] = updatedMarker;
      if (mounted) {
        setState(() {}); // Refresh the map with new marker
      }
    }
  }

  Future<Uint8List?> _getBytesFromUrl(String url, int width) async {
    try {
      ByteData data = await NetworkAssetBundle(Uri.parse(url)).load(url);
      ui.Codec codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(),
        targetWidth: width,
      );
      ui.FrameInfo fi = await codec.getNextFrame();
      return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
          .buffer
          .asUint8List();
    } catch (e) {
      print('Error occurred while fetching or processing image: $e');
      return null; // Return null in case of an error
    }
  }

  _addPolyLine() {
    setState(() {});
  }

  _getPolyline(String poly) {
    _addPolyLine();
  }

  @override
  Widget build(BuildContext context) {
    // throw Exception("Test first exception on crashlytics");

    EasyLoading.instance
      ..backgroundColor = Theme.of(context).dialogBackgroundColor
      ..dismissOnTap = false
      ..progressColor = Theme.of(context).dialogTheme.contentTextStyle?.color
      ..indicatorColor = Theme.of(context).dialogTheme.contentTextStyle?.color
      ..textColor = Theme.of(context).dialogTheme.contentTextStyle?.color;

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return;
          }
        },
        child: BlocConsumer<ExploreBloc, ExploreState>(
          listener: (context, state) async {
            if (state is LoadingState) {
              if (!EasyLoading.isShow) {
                EasyLoading.show(status: 'Loading...'.tr());
                EasyLoading.instance
                  ..backgroundColor = Theme.of(context).dialogBackgroundColor
                  ..dismissOnTap = false
                  ..progressColor =
                      Theme.of(context).dialogTheme.contentTextStyle?.color
                  ..indicatorColor =
                      Theme.of(context).dialogTheme.contentTextStyle?.color
                  ..textColor =
                      Theme.of(context).dialogTheme.contentTextStyle?.color;
              }
            } else if(state is TabChangeState){
              print("data reciver--->");
             // _getUserLocation();
              checkUserLogin();
            }else if(state is CheckAccessPlanSiteSuccess){
              EasyLoading.dismiss();
              if(state.isActive){
                _goToCreateCollection();
              }else{
                upgradePlanPopUp();
              }
            }
            else if (state is UserTokenSuccessState) {
              // User is logged in, now get location
              setState(() {
                isUserLoggedIn = true;
              });
              _getUserLocation();
            } else if (state is UserTokenFailState) {
              EasyLoading.dismiss();
              setState(() {
                isUserLoggedIn = false;
                _center = null;
                markerList.clear();
                dataList.clear();
                tmoSitesAvailable = "";
              });
            //  _getUserLocation(); // Still get location for map display
            } else if (state is FetchCurrentLocationState) {
              _center = LatLng(state.currentPosition.latitude,
                  state.currentPosition.longitude);
              GetIt.instance<UserSessionService>().currentLocation =_center;
              debugPrint(
                  "${state.currentPosition.latitude} lat and lng l  ${state.currentPosition.longitude}");
                fetchData();

            } else if (state is GetNearBySitesSuccessState) {
              if (state.nearbyLocation.isEmpty) {
                EasyLoading.dismiss();
              }
            } else if (state is GetSearchSitesSuccessState) {
              if (state.nearbyLocation.isEmpty) {
                EasyLoading.dismiss();
              }
            } else if (state is DataFetchFail) {
              EasyLoading.dismiss();
              try{
                if(state.failure is ExceptionFailure) {
                  showSnackBar(context, state.failure.props.first.toString());
                } else if (state.failure is NetworkFailure) {
                  showSnackBarNoInternet(context);
           
                } else if (state.failure is CacheFailure) {
                  print(" CacheFailure no token");
                  context.read<ExploreBloc>().add(ExploreCheckUserLoginEvent());
                }
              } catch (e) {
                print("Exception no token");
              }


            } else if (state is AddMarkerLatLngBoundState) {
              EasyLoading.dismiss();
              // mapController?.animateCamera(CameraUpdate.newLatLngBounds(state.latLngBounds, 30));
            } else if (state is RouteLoaded) {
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
            }
          },
          builder: (context, state) {
            if (state is ExploreInitial || state is LoadingState) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            else if (state is UserTokenFailState) {
             EasyLoading.dismiss();
              return centerLoginRequired(context); // Show login required UI
            }else if (state is LoadingState) {
           } else if (state is FetchCurrentLocationState) {
              // _center = LatLng(
              //     state.currentPosition.latitude, state.currentPosition.longitude);
              debugPrint("${_center?.latitude} lat and lng b  ${_center?.longitude}");
            } else if (state is AddMarkerLatLngBoundState) {
              mapController?.animateCamera(
                  CameraUpdate.newLatLngBounds(state.latLngBounds, 50));
            } else if (state is OnAddTapMarker) {
              markerList.add(state.marker);
            } else if (state is DataFetchFail) {
            } else if (state is GetNearBySitesSuccessState) {
              markerList.clear();
              if (state.nearbyLocation.isNotEmpty) {
                tmoSitesAvailable = "${state.nearbyLocation.length} Sites in this Area";
                isSearch = false;
                addMarker(state.nearbyLocation);
                dataList.clear();
                dataList.addAll(state.nearbyLocation);
              } else {
                tmoSitesAvailable = "label_expoler_no_sites_found_in_area".tr();
                dataList.clear();
                EasyLoading.dismiss();
              }
            } else if (state is GetSearchSitesSuccessState) {
              markerList.clear();
              if (state.nearbyLocation.isNotEmpty) {
                tmoSitesAvailable = tr('label_expoler_sites_in_area',
                    args: ['${state.nearbyLocation.length}']);
                isSearch = true;
                addMarker(state.nearbyLocation);
                dataList.clear();
                dataList.addAll(state.nearbyLocation);
              } else {
                tmoSitesAvailable = "label_expoler_no_sites_found_in_area".tr();

                dataList.clear();
              }
            }
            return mainUi(context);
          },
        ));
  }

  Widget mainUi(
      BuildContext context,
      ) {
    return PopScope(
      onPopInvoked: (bool pop) {
        if (_isSearchFocused) {
          sheetController.jumpTo(0);
        }
      },
      canPop: true,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: !isUserLoggedIn
            ? centerLoginRequired(context)
            : _center == null && locationPermission
            ? const Center(child: CircularProgressIndicator())
            : _center == null && !locationPermission
            ? centerLocationPermission()
            : SizedBox(
          height: double.infinity,
          child: Stack(
            children: [
              GoogleMap(
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                style: MapUtils.mapStyleWhite,
                onMapCreated: _onMapCreated,
                initialCameraPosition: CameraPosition(
                  target: _center!,
                  zoom: 5.0,
                ),
                markers: markerList.toSet(),
                polylines: Set<Polyline>.of(polylines.values),
              ),
              DraggableScrollableSheet(
                initialChildSize: 0.24,
                minChildSize: 0.24,
                maxChildSize: .90,
                controller: sheetController,
                builder: (BuildContext context, scrollController) {
                  return PropertyListModal(
                    controller: scrollController,
                    searchController: _searchController,
                    tmoSitesAvailable: tmoSitesAvailable,
                    searchedString: (searchKey) {
                      if (searchKey.isEmpty) {
                        scrollController.jumpTo(scrollController.initialScrollOffset);
                        if (_center != null) {
                          context.read<ExploreBloc>().add(
                            GetNearBySitesEvent(
                              NearBySitesParams(
                                latitude: _center!.latitude,
                                longitude: _center!.longitude,
                                radius: 12,
                              ),
                              true,
                            ),
                          );
                        }
                      } else {
                        context.read<ExploreBloc>().add(
                          SearchSitesByPhotoAlbumNameEvent(
                            SearchByPhotoAlbumNameParams(
                              latitude: _center!.latitude,
                              longitude: _center!.longitude,
                              // search: searchKey, 
                              photoAlbumName: searchKey,
                              page: 1,
                              limit: 10,
                              radius: 12,
                            ),
                          ),
                        );
                      }
                    },
                    searchFocusNode: searchFocusNode,
                    emptySearchString: () {
                      scrollController.jumpTo(scrollController.initialScrollOffset);
                      context.read<ExploreBloc>().add(
                        GetNearBySitesEvent(
                          NearBySitesParams(
                            latitude: _center!.latitude,
                            longitude: _center!.longitude,
                            radius: 12,
                          ),
                          true,
                        ),
                      );
                    },
                    createSite: (){
                      // context.pushNamed(SiteCreateViewScreen.name);
                      context.read<ExploreBloc>().add(CheckAccessPlanEvent());
                    },
                    indexClicked: (item) {
                      sheetController.jumpTo(.0);
                      scrollController.jumpTo(0);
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
                        builder: (context) => SitePreviewModal(
                          data: item,
                          latlng: _center,
                        ),
                      ).then((v) {
                        sheetController.jumpTo(.4);
                      });
                    },
                    list: dataList,
                  );
                },
              ),
            ],
          ),
        ),
      ),

    );
  }
  // New widget for login required screen
  Widget centerLoginRequired(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.login,
                size: 80,
                color: kLightPrimaryColor,
              ),
              SizedBox(height: 32),
              Text(
                "Login Required",
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                "please_login_to_view_and_explore_nearby_sites_access_to_site_information_requires_authentication".tr(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),

              InputFormButton(
                color: kLightPrimaryColor,
                cornerRadius: 8.0,
                onClick: () {
                  context.replaceNamed(SignInScreen.name);
                },
                titleText: 'btn_login'.tr(),
              )

            ],
          ),
        ),
      ),
    );
  }

  void _goToCreateCollection(){
     context.pushNamed(SiteCreateViewScreen.name);
  }
  upgradePlanPopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('plan_limits_exceeded'.tr()),
        content: Text('message_for_plan_upgrade'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              this.context.pushNamed(OrganizationPlanDetailScreen.name);
            },
            child: Text('txt_upgrade'.tr()),
          ),
        ],
      ),
    );
  }

  Widget centerLocationPermission() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return Scaffold(
      backgroundColor: colorScheme.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_off,
                size: 80,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
              SizedBox(height: 32),
              Text(
                "alt_msg_location_permission_required".tr(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                  "please_enable_location_permissions_to_view_nearby_sites_and_use_location_based_features".tr(),
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white70 : Colors.grey.shade700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      setState(() {
                        isClickForLocationSetting = true;
                      }); // Open app-specific permission settings
                      await openAppSettings();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "open_app_settings".tr(),
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  SizedBox(height: 16),
                  FutureBuilder<bool>(
                    future: Geolocator.isLocationServiceEnabled(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData && !snapshot.data!) {
                        return OutlinedButton(
                          onPressed: _getUserLocation,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            "retry".tr(),
                            style: TextStyle(fontSize: 16),
                          ),
                        );
                      }
                      return SizedBox.shrink(); // Don't show the button
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildBenefitItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.blue.shade600,
            size: 24,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  @override
  void dispose() {
    searchFocusNode.removeListener(_onFocusChange);
    searchFocusNode.dispose();
    WidgetsBinding.instance.removeObserver(this);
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
      sheetController.jumpTo(0);
      sheetController.animateTo(
        0.26, // Initial child size
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void checkUserLogin(){
    context.read<ExploreBloc>().add(ExploreCheckUserLoginEvent());
  }

  void fetchLocationCall(){
    context.read<ExploreBloc>().add(FetchCurrentLocationEvent());
  }
  void fetchData(){
    context.read<ExploreBloc>().add(GetNearBySitesEvent(
        NearBySitesParams(
            latitude: _center!.latitude,
            longitude: _center!.longitude,
            radius: 12),
        false));
  }
  Future<bool> _checkLocationBeforeAction() async {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Show dialog to enable location
      await locationEnableSettingDialog(
        context,
            () async {
          if (mounted) context.pop();
          await Geolocator.openLocationSettings();
        },
            () {
          if (mounted) context.pop();
        },
      );
      return false;
    }

    // Check location permission status
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      // Request permission if not granted
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return false;
      }
    }

    return true;
  }
  // Future<bool> _checkLocationBeforeAction() async {
  //   // Check if location services are enabled
  //   bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     // Show dialog to enable location
  //     await locationEnableSettingDialog(
  //       context,
  //           () async {
  //         if (mounted) context.pop();
  //         await Geolocator.openLocationSettings();
  //       },
  //           () {
  //         if (mounted) context.pop();
  //       },
  //     );
  //     return false;
  //   }
  //
  //   // Check location permission status
  //   LocationPermission permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied ||
  //       permission == LocationPermission.deniedForever) {
  //     // Request permission if not granted
  //     permission = await Geolocator.requestPermission();
  //     if (permission != LocationPermission.whileInUse &&
  //         permission != LocationPermission.always) {
  //       return false;
  //     }
  //   }
  //
  //   return true;
  // }

}
