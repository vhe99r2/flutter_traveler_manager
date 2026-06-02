import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:animated_marker/animated_marker.dart';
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
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:widget_to_marker/widget_to_marker.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/map_utils.dart';

import '../../../../core/util/show_snackbar.dart';
import '../../../outdoorSitePreview/presentation/pages/outdoor_site_preview_details.dart';
import '../../../sitePreview/data/models/OrganizationTmoSitePhoto.dart';

import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../data/models/Legs.dart';
import '../../data/models/Steps.dart';
import '../../domain/use_cases/get_steps_use_case.dart';
import '../bloc/direction_screen_bloc.dart';
import '../widgets/DirectionPreviewModal.dart';
import '../widgets/custom_image_marker.dart';
import '../widgets/steps_list_item.dart';

class DirectionsOutdoorScreen extends StatefulWidget {
  static const String name = "DirectionOutdoor";

  final String currentLat, currentLng;
  final int comingIndex;
  SiteDetailData items;

  DirectionsOutdoorScreen(
      {super.key,
      required this.items,
      required this.currentLat,
      required this.currentLng,
      required this.comingIndex});

  @override
  _DirectionsOutdoorScreenState createState() =>
      _DirectionsOutdoorScreenState();
}

class _DirectionsOutdoorScreenState extends State<DirectionsOutdoorScreen> {
  // Controller for the bottom sheet
  final DraggableScrollableController mainSheetController =
  DraggableScrollableController();
  final DraggableScrollableController directionSheetController =
  DraggableScrollableController();
  GoogleMapController? mapController;

  double _currentSheetPosition = 0.2;
  double _mapBottomPadding = 240.0;
  int selectedIndex = 1;

  int currentIndex = 0;
  LatLng? _center;
  List<Marker> markerList = <Marker>[];
  List<Marker> animateMarkerList = <Marker>[];
  List<Steps> steps = [];
  List<Legs> legs = [];
  String polyLine = "";
  String distance = "";
  bool isShowSteps = false;
  double screenWidth = 1;
  Timer? _timer;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  List<List<LatLng>> legsPolyline = [];

  final Map<int, String> transitsModes = {
    0: 'driving',
    1: 'walking',
    2: 'transit',
  };

  late BitmapDescriptor currentLocationMarker, nextLocationMarker, sitesMarker;

  updateMarkerImages() async {
    currentLocationMarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(20, 20)),
      'assets/icons/location_current_pin.png',
    );

    nextLocationMarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(25, 25)),
      'assets/icons/destination_site_marker.png',
    );

    sitesMarker = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(20, 20)),
      'assets/icons/sites_marker.png',
    );
  }

  @override
  void initState() {
    currentIndex=widget.comingIndex;
    updateMarkerImages();
    super.initState();
    _startLocationUpdates();
    _center = LatLng(
        double.parse(widget.currentLat), double.parse(widget.currentLng));
    fetchDirections();
    mainSheetController.addListener(_onBottomSheetPositionChanged);
    AddMarkers();
    _checkAndShowTravelSafety(); // Add this line

  }
  Future<void> _checkAndShowTravelSafety() async {
    final String siteId = widget.items.id.toString();
    final bool hasVisited = await SharedPreferencesHelper.hasVisitedSite(siteId);

    if (!hasVisited) {
      // Show dialog and mark as visited
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTravelSafetyDialog(context);
      });
      await SharedPreferencesHelper.addVisitedSite(siteId);
    }
  }
  void _startLocationUpdates() {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
        if (mounted) {
          context.read<DirectionScreenBloc>().add(FetchCurrentLocationEvent());
        }
      });
    });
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
              "Travel Safely!",textAlign: TextAlign.start,style: TextStyle(fontWeight: FontWeight.w400),),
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

  Future<void> AddMarkers() async {
    await updateMarkerImages();

    final marker = Marker(
        markerId: const MarkerId("current"),
        position: LatLng(
            double.parse(widget.currentLat), double.parse(widget.currentLng)),
        icon: currentLocationMarker,
        onTap: () {});

   // context.read<DirectionScreenBloc>().add(AddMarkerEvent(marker));

    addImageMarkers();

  }

  void updateCurrentMarkerPosition(LatLng latLng){
    final marker = Marker(
        markerId: const MarkerId("current"),
        position: latLng,
        icon: currentLocationMarker,
        onTap: () {});

   // context.read<DirectionScreenBloc>().add(UpdateCurrentMarkerEvent(marker));
  }

  Future<void> addImageMarkers() async {
    if (widget.items.organizationTmoSitePhoto != null) {
      for (int i = 0; i < widget.items.organizationTmoSitePhoto!.length; i++) {
        OrganizationTmoSitePhoto item = widget.items.organizationTmoSitePhoto![i];
        double sizeFactor = i == currentIndex ? 1.2 : 0.8;
        final Uint8List? markerIcon = await _getBytesFromUrl(item.imageLink ?? "", 150);

        final markerDestination = Marker(
            markerId: MarkerId(item.id.toString()),
            icon: await CustomMarkerImage(
              imagePath: markerIcon,
              isDissable: i >= currentIndex ? false : true,
            ).toBitmapDescriptor(
                logicalSize: Size(80 * sizeFactor, 80 * sizeFactor),
                imageSize: Size(120 * sizeFactor, 120 * sizeFactor)),
            position: LatLng(double.parse(item.imageLatitude ?? "0.0"),
                double.parse(item.imageLongitude ?? "0.0")),
            onTap: () {});
        if(mounted){
          context
              .read<DirectionScreenBloc>()
              .add(AddMarkerEvent(markerDestination));
        }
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
      return null;
    }
  }

  void _onBottomSheetPositionChanged() {
    setState(() {
      _currentSheetPosition = mainSheetController.size;
      // Adjust map padding based on bottom sheet position
      _mapBottomPadding = MediaQuery.of(context).size.height * _currentSheetPosition;
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  bool arePointsNearby(LatLng point1, LatLng point2,
      {double maxDistanceInMeters = 1.0}) {
    double distanceInMeters = Geolocator.distanceBetween(
      point1.latitude,
      point1.longitude,
      point2.latitude,
      point2.longitude,
    );

    return distanceInMeters <= maxDistanceInMeters;
  }

  List<LatLng> newDecodePolyline(String encodedPolyline) {
    PolylinePoints polylinePoints = PolylinePoints();
    List<PointLatLng> points = polylinePoints.decodePolyline(encodedPolyline);

    return points.map((point) => LatLng(point.latitude, point.longitude)).toList();
  }

  List<LatLng> decodePolyline(String encoded, LatLng startPoint) {
    bool isStartAdding = false;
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

      LatLng point = LatLng(lat / 1E5, lng / 1E5);

      if (isStartAdding || arePointsNearby(point, startPoint)) {
        isStartAdding = true;
        points.add(point);
      } else {
        continue;
      }
    }
    return points;
  }

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;

    return BlocConsumer<DirectionScreenBloc, DirectionScreenState>(
      listener: (context, state) {
        print("state is print $state");
        if (state is DirectionError) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          }
        } else if (state is DirectionLoaded) {
          EasyLoading.dismiss();
          if (state.data.status != "ZERO_RESULTS") {
            setState(() {
              steps = state.data.routes!.first.legs![currentIndex].steps!;
              legs = state.data.routes!.first.legs!;
              distance=legs[currentIndex].distance!.text??"";
              markerList.clear();
              legsPolyline.clear();
              
              for (var leg in legs) {
                if (legs.indexOf(leg) == currentIndex) {
                  final endLocationLat =
                  double.parse(leg.endLocation?.lat?.toString() ?? "0.0");
                  final endLocationLng =
                  double.parse(leg.endLocation?.lng?.toString() ?? "0.0");

                  final siteMarker = Marker(
                    markerId: const MarkerId("current_marker"),
                    position: LatLng(endLocationLat, endLocationLng),
                    anchor: const Offset(0.5, 0.5),
                    icon: legs.indexOf(leg) == currentIndex
                        ? nextLocationMarker
                        : sitesMarker,
                  );

                  markerList.add(siteMarker);
                }
                else {
                  final endLocationLat =
                  double.parse(leg.endLocation?.lat?.toString() ?? "0.0");
                  final endLocationLng =
                  double.parse(leg.endLocation?.lng?.toString() ?? "0.0");

                  final siteMarker = Marker(
                    markerId: MarkerId("site_${legs.indexOf(leg)}"),
                    position: LatLng(endLocationLat, endLocationLng),
                    anchor: const Offset(0.5, 0.5),
                    icon: legs.indexOf(leg) == currentIndex
                        ? nextLocationMarker
                        : sitesMarker,
                  );

                  markerList.add(siteMarker);
                }

                List<LatLng> legPolyline = [];

                var steps = leg.steps;
                for (var step in steps!) {
                  String? polyline = step.polyline?.points;
                  List<LatLng> decodedPoints = newDecodePolyline(polyline!);

                  legPolyline.addAll(decodedPoints);
                }

                legsPolyline.add(legPolyline);
              }
            });

            WidgetsBinding.instance.addPostFrameCallback((_) {
              _fitBoundsForRoute();
            });
          }
        }
        else if (state is DirectionLoading) {
          EasyLoading.show();
        }
        else if(state is FetchCurrentLocationState){
          setState(() {
            _center=LatLng(state.currentPosition.latitude, state.currentPosition.longitude);
            updateCurrentMarkerPosition(_center!);
          });
        }else if(state is UpdateCurrentMarker ){
          setState(() {
            markerList.removeWhere((marker) => marker.markerId == "current_marker");
            markerList.add(state.marker);
          });
          mapController?.animateCamera(CameraUpdate.newLatLng(_center!));
          List<LatLng> markerPositions = markerList.map((marker) => marker.position).toList();
          _fitBounds(mapController!, markerPositions);
        }
        else if (state is OnIndexChangeState) {
          setState(() {
            currentIndex = state.index;
            steps = legs[currentIndex].steps!;
            distance=legs[currentIndex].distance!.text??"";
            markerList.removeWhere((marker) => marker.markerId == "current_marker");

            LatLng currentLegEnd = LatLng(
                double.parse(
                    legs[currentIndex].endLocation?.lat?.toString() ?? "0.0"),
                double.parse(
                    legs[currentIndex].endLocation?.lng?.toString() ?? "0.0"));

            if (currentIndex != 0) {
              LatLng previousLegEnd = LatLng(
                  double.parse(legs[currentIndex - 1].endLocation?.lat?.toString() ?? "0.0"),
                  double.parse(legs[currentIndex - 1].endLocation?.lng?.toString() ?? "0.0"));

              LatLngBounds bounds = LatLngBounds(
                southwest: LatLng(
                  min(previousLegEnd.latitude, currentLegEnd.latitude),
                  min(previousLegEnd.longitude, currentLegEnd.longitude),
                ),
                northeast: LatLng(
                  max(previousLegEnd.latitude, currentLegEnd.latitude),
                  max(previousLegEnd.longitude, currentLegEnd.longitude),
                ),
              );

              mapController?.animateCamera(
                CameraUpdate.newLatLngBounds(bounds, 70.0),
              );
            }

            final currentLegMarker = Marker(
              markerId: const MarkerId("current_marker"),
              position: currentLegEnd,
              icon: nextLocationMarker,
              anchor: const Offset(0.5, 0.5),
            );

            markerList.add(currentLegMarker);

            for (int i = 0; i < legs.length; i++) {
              LatLng futureLegEnd = LatLng(
                  double.parse(legs[i].endLocation?.lat?.toString() ?? "0.0"),
                  double.parse(legs[i].endLocation?.lng?.toString() ?? "0.0"));

              markerList.removeWhere((marker) => marker.markerId == "site_$i");

              final futureLegMarker = Marker(
                markerId: MarkerId("site_$i"),
                position: futureLegEnd,
                icon: sitesMarker,
                anchor: const Offset(0.5, 0.5),
              );

              markerList.add(futureLegMarker);
            }
          });
          addImageMarkers();
        } else if (state is Addmarker) {
          setState(() {
            markerList.removeWhere((oldMarker)=>oldMarker.markerId==state.marker.markerId);
            markerList.add(state.marker);
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              // Google Map with dynamic padding
              Positioned.fill(
                child: AnimatedMarker(
                    staticMarkers: markerList.toSet(),
                    animatedMarkers: animateMarkerList.toSet(),
                    duration: const Duration(seconds: 3), // change the animation duration
                    fps: 30, // change the animation frames per second
              builder: (context,animatedMarkers){
               return GoogleMap(
                  padding: EdgeInsets.only(bottom: _mapBottomPadding),
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  compassEnabled: true,
                  zoomControlsEnabled: false,
                  style: MapUtils.mapStyleWhite,
                  onMapCreated: _onMapCreated,
                  markers: {
               ...animatedMarkers,
               ...markerList.toSet(), // add static markers here
               },
                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                        double.parse(widget
                            .items
                            .organizationTmoSitePhoto![currentIndex]
                            .imageLatitude!),
                        double.parse(widget
                            .items
                            .organizationTmoSitePhoto![currentIndex]
                            .imageLongitude!)),
                    zoom: 14.4746,
                  ),
                  polylines: createPolylines(legsPolyline),
                );
              }
              )
              ),
              // Bottom Sheet

              isShowSteps
                  ? DraggableScrollableSheet(
                controller: directionSheetController,
                maxChildSize: .5,
                initialChildSize: .45,
                minChildSize: 0.35,
                snapSizes: const [0.35, 0.45, .5],
                snap: true,
                builder: (BuildContext context,
                    ScrollController scrollController) {
                  return Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .bottomSheetTheme
                          .backgroundColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 20),
                          child: Row(
                            children: [
                              Text("${widget.items.photoAlbumName}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontSize: 18)),
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    isShowSteps = false;
                                  });
                                },
                                child: Text(
                                  'btn_txt_done'.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                      color:
                                      HexColor.fromHex("#235DE3"),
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
                                  padding: EdgeInsets.only(
                                      bottom: 8.0,
                                      left: screenWidth * 0.25,
                                      right: 8.0),
                                  child: Column(
                                    children: [
                                      StepsListItem(
                                          listItem: steps[index]),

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
              )
                  : DraggableScrollableSheet(
                  minChildSize: 0.40,
                  initialChildSize: .45,
                  snap: false,
                  controller: mainSheetController,
                  builder: (BuildContext context, scrollController) {
                    return DirectionPreviewModal(
                      data: widget.items,
                      distance: distance,
                      onClosePress: () {},
                      onDirectionPress: () {
                        setState(() {
                          isShowSteps = true;
                        });
                      },
                      onNextScreen: () async {
                        if (currentIndex <= widget.items.organizationTmoSitePhoto!.length - 1) {
                          // context.read<DirectionScreenBloc>().add(OnIndexChange(currentIndex+1));
                          var index = await context.pushNamed(
                              OutdoorSitePreviewDetails.name,
                              queryParameters: {
                                'index': currentIndex.toString()
                              },
                              extra: widget.items);
                          if (index != null) {
                            print("Index----${index}");
                            int indexNumber = index as int;
                            context.read<DirectionScreenBloc>().add(OnIndexChange(indexNumber));
                           // context.read<DirectionScreenBloc>().add(FetchCurrentLocationEvent());
                          } else {
                            context.pop();
                          }
                        }
                      },
                      index: currentIndex,
                    );
                  }),
            ],
          ),
        );
      },
    );
  }

  Set<Polyline> createPolylines(List<List<LatLng>> legPolylines) {
    Set<Polyline> polylines = {};

    for (int i = 0; i < legPolylines.length; i++) {
      if(i!=0){

        if(i >= currentIndex){
          polylines.add(
            Polyline(
                polylineId: PolylineId('leg_$i'),
                points: legPolylines[i],
                color: HexColor.fromHex("#808080"),
                width: 7
            ),
          );
        }else{
          polylines.add(
            Polyline(
                polylineId: PolylineId('leg_$i'),
                points: legPolylines[i],
                color: HexColor.fromHex("#808080"),
                width: 7
            ),
          );
        }

      }
    }

    return polylines;
  }


  void fetchDirections() {
    polylines.clear();
    polylineCoordinates.clear();
    steps.clear();
    markerList.clear();

    List<OrganizationTmoSitePhoto> photos =
        widget.items.organizationTmoSitePhoto ?? [];
    if (photos.isEmpty) return;

    String originLat = widget.currentLat;
    String originLng = widget.currentLng;

    String destLat = photos.last.imageLatitude ?? widget.currentLat;
    String destLng = photos.last.imageLongitude ?? widget.currentLng;

    String waypoints = photos
        .map((photo) => '${photo.imageLatitude},${photo.imageLongitude}')
        .join('|');

    context.read<DirectionScreenBloc>().add(GetDirectionEvent(GetStepParams(
      originLat: originLat,
      originLng: originLng,
      destLat: destLat,
      destLng: destLng,
      waypoints: waypoints,
      mode: transitsModes[selectedIndex] ?? 'walking',
    )));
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

    if (double.parse(widget.currentLat) < minLat) {
      minLat = double.parse(widget.currentLat);
    }
    if (double.parse(widget.currentLat) > maxLat) {
      maxLat = double.parse(widget.currentLat);
    }
    if (double.parse(widget.currentLng) < minLng) {
      minLng = double.parse(widget.currentLng);
    }
    if (double.parse(widget.currentLng) > maxLng) {
      maxLng = double.parse(widget.currentLng);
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
  void _fitBounds(GoogleMapController mapController, List<LatLng> points) {
    if (points.isEmpty) return;

    double minLat = points.map((p) => p.latitude).reduce((a, b) => a < b ? a : b);
    double maxLat = points.map((p) => p.latitude).reduce((a, b) => a > b ? a : b);
    double minLng = points.map((p) => p.longitude).reduce((a, b) => a < b ? a : b);
    double maxLng = points.map((p) => p.longitude).reduce((a, b) => a > b ? a : b);

    LatLngBounds bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    mapController.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 70.0), // Padding for better visibility
    );
  }


  @override
  void dispose() {
    mainSheetController.dispose();
    directionSheetController.dispose();
    _timer?.cancel();
    mapController?.dispose();
    super.dispose();
  }
}