import 'dart:async';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/presentation/widgets/widget_to_map_icon.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/extension/map_utlils.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/widgets/custom_marker.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../data/models/Steps.dart';
import '../../domain/entities/direction_steps.dart';
import '../../domain/use_cases/get_steps_use_case.dart';
import '../bloc/direction_screen_bloc.dart';
import '../widgets/steps_list_item.dart';
import 'directions_outdoor_screen.dart';

class DirectionsScreen extends StatefulWidget {
  static const String name = "Direction";

  final String lat, lng;
  TmoSiteNearByItems items;

  DirectionsScreen({super.key, required this.items, required this.lat, required this.lng});

  @override
  _DirectionsScreenState createState() => _DirectionsScreenState();
}

class _DirectionsScreenState extends State<DirectionsScreen> {
  // Controller for the bottom sheet
  final DraggableScrollableController mainSheetController = DraggableScrollableController();
  final DraggableScrollableController directionSheetController = DraggableScrollableController();
  GoogleMapController? mapController;

  double _currentSheetPosition = 0.2;
  double _mapBottomPadding = 240.0;
  int selectedIndex = 1;
  LatLng? _center;
  List<Marker> markerList = <Marker>[];
  List<Steps> steps = [];
  String polyLine = "";
  bool isShowSteps = false;
  double screenWidth = 1;
  Timer? _timer;
  SiteDetailData? siteDetailData;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  // bool _isFirstTime = true;
  bool locationPermission = true;
  bool isClickForLocationSetting = false;

  final Map<int, String> _modeMap = {
    0: 'driving',
    1: 'walking',
    2: 'transit',
  };

  @override
  void initState() {
    super.initState();
    _center = LatLng(double.parse(widget.lat), double.parse(widget.lng));
  //  _startLocationUpdates();
    _getUserLocation();
    fetchDirections();
    mainSheetController.addListener(_onBottomSheetPositionChanged);
    AddMarkers();
    _checkAndShowTravelSafety(); // Add this line
  }
  Future<void> _checkAndShowTravelSafety() async {
    final String siteId = widget.items.tmoSiteId.toString();
    final bool hasVisited = await SharedPreferencesHelper.hasVisitedSite(siteId);

    if (!hasVisited) {
      // Show dialog and mark as visited
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTravelSafetyDialog(context);
      });
      await SharedPreferencesHelper.addVisitedSite(siteId);
    }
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
          isClickForLocationSetting = true;
          locationEnableSettingDialog(context, () async {
            context.pop();
            await Geolocator.openLocationSettings();
          });
        }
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
    context.read<DirectionScreenBloc>().add(StartChangeLocationUpdate());
  }



  Future<void> AddMarkers() async {

    final BitmapDescriptor customIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(30, 30)),
      'assets/icons/location_current_pin.png',
    );

    final marker = Marker(
        markerId: const MarkerId("current"),
        position: LatLng(double.parse(widget.lat), double.parse(widget.lng)),
        icon: customIcon,
        onTap: () {});

    //context.read<DirectionScreenBloc>().add(AddMarkerEvent(marker));

    final Uint8List? markerIcon = await _getBytesFromUrl(widget.items.imageLink ?? "", 100);
    final markerDestination = Marker(
        markerId: MarkerId(widget.items.tmoSiteId.toString()),
        position: LatLng(
            widget.items.latitude != null ? double.parse(widget.items.latitude!) : 0.0,
            widget.items.longitude != null ? double.parse(widget.items.longitude!) : 0.0
        ),
        icon: await CustomMarker(imagePath: markerIcon).toBitmapDescriptor(
            logicalSize: const Size(30, 30),
            imageSize: const Size(60, 60)),
        onTap: () {});
if(mounted){
  context.read<DirectionScreenBloc>().add(AddMarkerEvent(markerDestination));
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
      return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
    } catch (e) {
      print('Error occurred while fetching or processing image: $e');
      return null;
    }
  }

  void _onBottomSheetPositionChanged() {
    setState(() {
      _currentSheetPosition = mainSheetController.size;
      // Adjust map padding based on bottom sheet position
      _mapBottomPadding =
          MediaQuery.of(context).size.height * _currentSheetPosition;
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  List<LatLng> decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }

  @override
  Widget build(BuildContext context) {
    screenWidth= MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return BlocConsumer<DirectionScreenBloc, DirectionScreenState>(
      listener: (context, state) {
        print("state is print $state");
        if (state is DirectionError) {
          EasyLoading.dismiss();
        } else if (state is DirectionLoaded) {
          EasyLoading.dismiss();
          // if (_isFirstTime) {
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     showTravelSafetyDialog(context);
          //   });
          //   _isFirstTime = false;
          // }
          if(state.data.status !="ZERO_RESULTS"){
            steps=state.data.routes!.first.legs!.first.steps!;
            List<LatLng> result = decodePolyline(state.data.routes!.first.overviewPolyline!.points!);

            print("Result of polyline : $result");
            if (result.isNotEmpty) {
              polylineCoordinates = result;
              PolylineId id = const PolylineId("poly");
              Polyline polyline = Polyline(
                  polylineId: id,
                  color: kLightPrimaryColor,
                  width: 5,
                  points:polylineCoordinates);
              polylines[id] = polyline;
            }

            WidgetsBinding.instance.addPostFrameCallback((_) {
              _fitBoundsForRoute();
            });
          }
        }else if(state is FetchCurrentLocationState){
          _center=LatLng(state.currentPosition.latitude, state.currentPosition.longitude);
          if (mapController != null) {
            mapController!.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: _center!,
                  zoom: 16, // adjust zoom level as needed
                ),
              ),
            );
          }
        }else if(state is StartUpdateChangeLocationState){
          print("location change ${state.changePosition.latitude} ${state.changePosition.longitude}");
          _center=LatLng(state.changePosition.latitude, state.changePosition.longitude);
          if (mapController != null) {
            mapController!.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: _center!,
                  zoom: 16, // adjust zoom level as needed
                ),
              ),
            );
          }
        }
        else if(state is DirectionLoading){
          EasyLoading.show();
        }
        else if (state is SiteDetailsError) {
          print("error at  ${state.failure}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {

          }
        } else if (state is SiteDetailsLoaded) {
          siteDetailData=state.response;
        }
      },
      builder: (context, state) {
        if(state is Addmarker){
          markerList.add(state.marker);
        }
        return Scaffold(
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavigationOption(
                    icon: Icons.directions_car_outlined,
                    label:'label_mode_driving'.tr(),
                    onSelect: () {
                      setState(() {
                        selectedIndex = 0;
                        fetchDirections();
                      });
                    },
                    index: 0),

                _buildNavigationOption(
                    icon: Icons.directions_walk_outlined,
                    label: 'label_mode_walking'.tr(),
                    onSelect: () {
                      setState(() {
                        selectedIndex = 1;
                        fetchDirections();
                      });
                    },
                    index: 1),

                _buildNavigationOption(
                    icon: Icons.directions_bus_outlined,
                    label: 'label_mode_transit'.tr(),
                    onSelect: () {
                      setState(() {
                        selectedIndex = 2;
                        fetchDirections();
                      });
                    },
                    index: 2),
              ],
            ),
          ),
          body: Stack(
            children: [
              // Google Map with dynamic padding
              Positioned.fill(
                child: GoogleMap(
                  padding: EdgeInsets.only(bottom: _mapBottomPadding),
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  style: MapUtils.mapStyleWhite,
                  onMapCreated: _onMapCreated,
                  markers: markerList.toSet(),
                  initialCameraPosition: CameraPosition(target: _center!),
                  polylines: Set<Polyline>.of(polylines.values),
                ),
              ),
              // Bottom Sheet

              DraggableScrollableSheet(
                controller: mainSheetController,
                maxChildSize: .4,
                initialChildSize: .39,
                minChildSize: 0.2,
                snapSizes: const [0.2, 0.4],
                snap: true,
                builder: (BuildContext context, ScrollController scrollController) {
                  final theme = Theme.of(context);
                  final isDark = theme.brightness == Brightness.dark;
                  return Container(

                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).bottomSheetTheme.backgroundColor,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).bottomSheetTheme.dragHandleColor,
                              borderRadius: const BorderRadius.all(Radius.circular(10)),
                            ),
                            height: 6,
                            width: 40,
                            margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
                          ),
                        ),
                        // 4.heightBox,
                        Align(
                          alignment: Alignment.topLeft,
                          child: TextButton(
                              onPressed: () {
                                context.pop();
                                // Navigator.of(context).pop();
                                // widget.onClosePress();
                              },
                              child: Text("dialog_btn_cancel".tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: Colors.blue.shade800,
                                  ))),
                        ),
                        8.heightBox,
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Location Inputs

                            Container(
                              decoration: BoxDecoration(
                                color: isDark? Colors.grey.shade800: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 4,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // From location
                                  Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                           "${"from".tr()}:",
                                            style: TextStyle(
                                              color: kLightCommonInputHintText,
                                              fontSize: 17,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          flex: 4,
                                          child: Text(
                                            'label_my_location'.tr(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                              color: HexColor.fromHex("#235DE3"),
                                              fontSize: 18,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Divider(
                                    height: 1,
                                    color: Colors.grey,
                                  ),
                                  // To location
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            "${"label_to".tr()}:",
                                            style: TextStyle(
                                              color: kLightCommonInputHintText,
                                              fontSize: 17,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          flex: 4,
                                          child: Text(
                                            '${widget.items.photoAlbumName}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                              color: isDark? Colors.white: HexColor.fromHex(
                                                  "#444548"),
                                              fontWeight: FontWeight.normal,
                                              fontSize: 18,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),

                            // GO Button
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Implement navigation logic
                                  setState(() {
                                    isShowSteps=true;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: HexColor.fromHex("#34C759"),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16, horizontal: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child:  Text(
                                  'label_go'.tr(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            Container(child: const SizedBox(height: 5)),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              if(isShowSteps)
                DraggableScrollableSheet(
                  controller: directionSheetController,
                  maxChildSize: .4,
                  initialChildSize: .39,
                  minChildSize: 0.2,
                  snapSizes: const [0.2, 0.4],
                  snap: true,
                  builder: (BuildContext context, ScrollController scrollController) {
                    return Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        color: Theme.of(context).bottomSheetTheme.backgroundColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [

                          Container(
                            margin:
                            const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text("${widget.items.photoAlbumName}",
                                      maxLines: 1,
                                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontSize: 18)),
                                ),
                                InkWell(
                                  onTap: () {
                                    if(widget.items.albumLocation==0) {
                                      context.pushReplacementNamed(DirectionsOutdoorScreen.name,extra: siteDetailData, pathParameters: {
                                        'lat': (_center?.latitude??widget.lat).toString(),
                                        "lng":(_center?.longitude??widget.lat).toString(),
                                        "index":"0"
                                      });
                                    }else{
                                      context.pop();
                                    }
                                  },
                                  child: Text(
                                    'btn_txt_done'.tr(),
                                    style: Theme.of(context).textTheme.titleSmall
                                        ?.copyWith(
                                        color: HexColor.fromHex("#235DE3"),
                                        fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          4.heightBox,

                          const Divider(
                            height: 1,
                          ),

                          Expanded(
                            child: ListView.builder(
                                itemCount: steps.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 8.0,left:screenWidth*0.25,right: 8.0),
                                    child: Column(
                                      children: [

                                        StepsListItem(listItem: steps[index]),

                                        2.heightBox,
                                        //const Divider(),
                                      ],
                                    ),
                                  );
                                }),
                          )
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void showTravelSafetyDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Text("Travel Safely!"),
          content: const Text("\nPlease obey all traffic laws and signals when driving, walking, or taking public transportation.\n\n"
              "Be aware of your surroundings and be mindful of pedestrians, cyclists, and other vehicles.\n\n"
              "Your safety is our priority.\n"
              "Travel responsibly!",textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.w400),),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK",style: TextStyle(color: Colors.blue),),
            ),
          ],
        );
      },
    );
  }
  void fetchDirections() {
    polylines.clear();
    polylineCoordinates.clear();
    steps.clear();
    context.read<DirectionScreenBloc>().add(FetchCurrentLocationEvent());
    context.read<DirectionScreenBloc>().add(GetDirectionEvent(GetStepParams(
        originLat: widget.lat,
        originLng: widget.lng,
        destLat: widget.items.latitude!,
        destLng: widget.items.longitude!,
        mode: _modeMap[selectedIndex] ?? 'walking')));


    context.read<DirectionScreenBloc>().add(SitePreviewGetDataEvent(widget.items.tmoSiteId!.toInt()));
  }

  void _startLocationUpdates() {
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if(mounted) context.read<DirectionScreenBloc>().add(FetchCurrentLocationEvent());
    });
  }

  void _fitBoundsForRoute() {
    if (polylineCoordinates.isEmpty || mapController == null) return;

    double minLat = polylineCoordinates.first.latitude;
    double maxLat = polylineCoordinates.first.latitude;
    double minLng = polylineCoordinates.first.longitude;
    double maxLng = polylineCoordinates.first.longitude;

    for (var point in polylineCoordinates) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    final bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(
        bounds,
        70.0,
      ),
    );
  }

  Widget _buildNavigationOption({
    required IconData icon,
    required String label,
    required int index,
    required Function() onSelect,
  }) {
    return GestureDetector(
      onTap: onSelect,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: selectedIndex == index
                ? HexColor.fromHex("#235DE3")
                : HexColor.fromHex("#9B99A9"),
            size: 30,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: selectedIndex == index
                  ? HexColor.fromHex("#235DE3")
                  : HexColor.fromHex("#9B99A9"),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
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


  @override
  void dispose() {
    mainSheetController.dispose();
    directionSheetController.dispose();
    mapController?.dispose();
    _timer?.cancel();
    super.dispose();
  }
}
