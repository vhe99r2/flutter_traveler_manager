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
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/direction/domain/use_cases/get_steps_use_case.dart';
import 'package:tmo_institution/features/direction/presentation/pages/directions_outdoor_screen.dart';
import 'package:tmo_institution/features/direction/presentation/widgets/steps_list_item.dart';
import 'package:widget_to_marker/widget_to_marker.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/map_utils.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/presentation/widgets/custom_marker.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../data/models/Steps.dart';
import '../bloc/direction_screen_bloc.dart';

class DirectionsScreen extends StatefulWidget {
  static const String name = "Direction";

  final String lat, lng;
  TmoSiteNearByItems items;

  DirectionsScreen(
      {super.key, required this.items, required this.lat, required this.lng});

  @override
  _DirectionsScreenState createState() => _DirectionsScreenState();
}

class _DirectionsScreenState extends State<DirectionsScreen> {
  // Controller for the bottom sheet
  DraggableScrollableController mainSheetController =
      DraggableScrollableController();
  DraggableScrollableController directionSheetController =
      DraggableScrollableController();
  GoogleMapController? mapController;

  double _currentSheetPosition = 0.2;
  double _mapBottomPadding = 240.0;
  int selectedIndex = 1;

  List<Marker> markerList = <Marker>[];
  List<Steps> steps = [];
  String polyLine = "";
  bool isShowSteps = false;
  double screenWidth = 1;
  SiteDetailData? siteDetailData;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  Timer? _timer;

  final Map<int, String> _modeMap = {
    0: 'driving',
    1: 'walking',
    2: 'transit',
  };

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
    fetchDirections();
    mainSheetController.addListener(_onBottomSheetPositionChanged);

    AddMarkers();
  }



  void _startLocationUpdates() {
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      context.read<DirectionScreenBloc>().add(FetchCurrentLocationEvent());
    });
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

    context.read<DirectionScreenBloc>().add(AddMarkerEvent(marker));

    final Uint8List? markerIcon =
        await _getBytesFromUrl(widget.items.imageLink ?? "", 100);
    final markerDestination = Marker(
        markerId: MarkerId(widget.items.tmoSiteId.toString()),
        position: LatLng(
            widget.items.latitude != null
                ? double.parse(widget.items.latitude!)
                : 0.0,
            widget.items.longitude != null
                ? double.parse(widget.items.longitude!)
                : 0.0),
        icon: await CustomMarker(imagePath: markerIcon).toBitmapDescriptor(
            logicalSize: const Size(30, 30), imageSize: const Size(60, 60)),
        onTap: () {});

    context.read<DirectionScreenBloc>().add(AddMarkerEvent(markerDestination));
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
    screenWidth = MediaQuery.of(context).size.width;

    return BlocConsumer<DirectionScreenBloc, DirectionScreenState>(
      listener: (context, state) {
        print("state is print $state");
        if (state is DirectionError) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              print(" CacheFailure no token");
            }
          } catch (e) {
            print("Exception no token");
          }
        } else if (state is DirectionLoaded) {
          EasyLoading.dismiss();
          if (state.data.status != "ZERO_RESULTS") {
            steps = state.data.routes!.first.legs!.first.steps!;
            List<LatLng> result = decodePolyline(
                state.data.routes!.first.overviewPolyline!.points!);

            print("Result of polyline : $result");
            if (result.isNotEmpty) {
              polylineCoordinates = result;

              PolylineId id = const PolylineId("poly");
              Polyline polyline = Polyline(
                  polylineId: id,
                  color: Theme.of(context).colorScheme.primary,
                  width: 5,
                  points: polylineCoordinates);
              polylines[id] = polyline;
            }

            WidgetsBinding.instance.addPostFrameCallback((_) {
              _fitBoundsForRoute();
            });
          }
        } else if (state is DirectionLoading) {
          EasyLoading.show();
        } else if (state is SiteDetailsError) {
          print("error at  ${state.failure}");
        } else if (state is SiteDetailsLoaded) {
          siteDetailData = state.response;
        }
      },
      builder: (context, state) {
        if (state is Addmarker) {
          markerList.add(state.marker);
        }
        return Scaffold(
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavigationOption(
                    icon: Icons.directions_car_outlined,
                    label: 'lable_mode_driving'.tr(),
                    onSelect: () {
                      setState(() {
                        selectedIndex = 0;
                        fetchDirections();
                      });
                    },
                    index: 0),
                _buildNavigationOption(
                    icon: Icons.directions_walk_outlined,
                    label: 'lable_mode_walking'.tr(),
                    onSelect: () {
                      setState(() {
                        selectedIndex = 1;
                        fetchDirections();
                      });
                    },
                    index: 1),
                _buildNavigationOption(
                    icon: Icons.directions_bus_outlined,
                    label: 'lable_mode_transit'.tr(),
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
              Positioned.fill(
                child: GoogleMap(
                  padding: EdgeInsets.only(bottom: _mapBottomPadding),
                  myLocationEnabled: false,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  style: MapUtils.mapStyleWhite,
                  onMapCreated: _onMapCreated,
                  markers: markerList.toSet(),
                  initialCameraPosition: CameraPosition(
                    target: LatLng(double.parse(widget.items.latitude!),
                        double.parse(widget.items.longitude!)),
                    zoom: 14.4746,
                  ),
                  polylines: Set<Polyline>.of(polylines.values),
                ),
              ),
              DraggableScrollableSheet(
                controller: mainSheetController,
                maxChildSize: .45,
                initialChildSize: .44,
                minChildSize: 0.2,
                snapSizes: const [0.2, 0.45],
                snap: true,
                builder:
                    (BuildContext context, ScrollController scrollController) {
                  return Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).bottomSheetTheme.backgroundColor,
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).shadowColor.withOpacity(0.3),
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
                              color: Theme.of(context)
                                  .bottomSheetTheme
                                  .dragHandleColor,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                            ),
                            height: 6,
                            width: 40,
                            margin: const EdgeInsets.fromLTRB(0, 15, 0, 5),
                          ),
                        ),
                        4.heightBox,
                        Align(
                          alignment: Alignment.topLeft,
                          child: TextButton(
                              onPressed: () {
                                context.pop();
                              },
                              child: Text("cancel".tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: Theme.of(context).colorScheme.primary,
                                  ))),
                        ),
                        12.heightBox,
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Theme.of(context).shadowColor.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 4,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            'direction_from'.tr(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium,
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
                                              color: Theme.of(context).colorScheme.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    height: 1,
                                    color: Theme.of(context).dividerColor,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            'label_to:'.tr(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelMedium,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          flex: 4,
                                          child: Text(
                                            '${widget.items.photoAlbumName}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    isShowSteps = true;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context).colorScheme.tertiary,
                                  foregroundColor: Theme.of(context).colorScheme.onTertiary,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 24, horizontal: 24),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'label_go'.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              if (isShowSteps)
                DraggableScrollableSheet(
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
                        color:
                        Theme.of(context).bottomSheetTheme.backgroundColor,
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
                                Expanded(
                                  child: Text("${widget.items.photoAlbumName}",
                                      maxLines: 1,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall),
                                ),
                                InkWell(
                                  onTap: () {
                                    if (widget.items.albumLocation == 0) {
                                      context.pushReplacementNamed(
                                          DirectionsOutdoorScreen.name,
                                          extra: siteDetailData,
                                          pathParameters: {
                                            'lat': widget.lat,
                                            "lng": widget.lng
                                          });
                                    } else {
                                      context.pop();
                                    }
                                  },
                                  child: Text(
                                    'btn_txt_done'.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          4.heightBox,
                          Divider(
                            height: 1,
                            color: Theme.of(context).dividerColor,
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
                                        StepsListItem(listItem: steps[index]),
                                        2.heightBox,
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

  // Widget build(BuildContext context) {
  //   screenWidth = MediaQuery.of(context).size.width;
  //
  //   return BlocConsumer<DirectionScreenBloc, DirectionScreenState>(
  //     listener: (context, state) {
  //       print("state is print $state");
  //       if (state is DirectionError) {
  //         EasyLoading.dismiss();
  //         try{
  //           if (state.failure is ExceptionFailure) {
  //             showSnackBar(context, state.failure.props.first.toString());
  //           } else if (state.failure is NetworkFailure) {
  //             showSnackBarNoInternet(context);
  //           } else if (state.failure is CacheFailure) {
  //             print(" CacheFailure no token");
  //           }
  //         } catch (e) {
  //           print("Exception no token");
  //         }
  //
  //       } else if (state is DirectionLoaded) {
  //         EasyLoading.dismiss();
  //         if (state.data.status != "ZERO_RESULTS") {
  //           steps = state.data.routes!.first.legs!.first.steps!;
  //           List<LatLng> result = decodePolyline(
  //               state.data.routes!.first.overviewPolyline!.points!);
  //
  //           print("Result of polyline : $result");
  //           if (result.isNotEmpty) {
  //             polylineCoordinates = result;
  //
  //             PolylineId id = const PolylineId("poly");
  //             Polyline polyline = Polyline(
  //                 polylineId: id,
  //                 color: kLightPrimaryColor,
  //                 width: 5,
  //                 points: polylineCoordinates);
  //             polylines[id] = polyline;
  //           }
  //
  //           WidgetsBinding.instance.addPostFrameCallback((_) {
  //             _fitBoundsForRoute();
  //           });
  //         }
  //       } else if (state is DirectionLoading) {
  //         EasyLoading.show();
  //       } else if (state is SiteDetailsError) {
  //         print("error at  ${state.failure}");
  //       } else if (state is SiteDetailsLoaded) {
  //         siteDetailData = state.response;
  //       }
  //     },
  //     builder: (context, state) {
  //       if (state is Addmarker) {
  //         markerList.add(state.marker);
  //       }
  //       return Scaffold(
  //         bottomNavigationBar: Container(
  //           padding: const EdgeInsets.symmetric(vertical: 18),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //             children: [
  //               _buildNavigationOption(
  //                   icon: Icons.directions_car_outlined,
  //                   label: 'lable_mode_driving'.tr(),
  //                   onSelect: () {
  //                     setState(() {
  //                       selectedIndex = 0;
  //                       fetchDirections();
  //                     });
  //                   },
  //                   index: 0),
  //               _buildNavigationOption(
  //                   icon: Icons.directions_walk_outlined,
  //                   label: 'lable_mode_walking'.tr(),
  //                   onSelect: () {
  //                     setState(() {
  //                       selectedIndex = 1;
  //                       fetchDirections();
  //                     });
  //                   },
  //                   index: 1),
  //               _buildNavigationOption(
  //                   icon: Icons.directions_bus_outlined,
  //                   label: 'lable_mode_transit'.tr(),
  //                   onSelect: () {
  //                     setState(() {
  //                       selectedIndex = 2;
  //                       fetchDirections();
  //                     });
  //                   },
  //                   index: 2),
  //             ],
  //           ),
  //         ),
  //         body: Stack(
  //           children: [
  //             // Google Map with dynamic padding
  //             Positioned.fill(
  //               child: GoogleMap(
  //                 padding: EdgeInsets.only(bottom: _mapBottomPadding),
  //                 myLocationEnabled: false,
  //                 myLocationButtonEnabled: false,
  //                 zoomControlsEnabled: false,
  //                 style: MapUtils.mapStyleWhite,
  //                 onMapCreated: _onMapCreated,
  //                 markers: markerList.toSet(),
  //                 initialCameraPosition: CameraPosition(
  //                   target: LatLng(double.parse(widget.items.latitude!),
  //                       double.parse(widget.items.longitude!)),
  //                   zoom: 14.4746,
  //                 ),
  //                 polylines: Set<Polyline>.of(polylines.values),
  //               ),
  //             ),
  //             // Bottom Sheet
  //
  //             DraggableScrollableSheet(
  //               controller: mainSheetController,
  //               maxChildSize: .45,
  //               initialChildSize: .44,
  //               minChildSize: 0.2,
  //               snapSizes: const [0.2, 0.45],
  //               snap: true,
  //               builder:
  //                   (BuildContext context, ScrollController scrollController) {
  //                 return Container(
  //                   padding:
  //                       const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
  //                   decoration: BoxDecoration(
  //                     color: Colors.grey.shade200,
  //                     borderRadius:
  //                         const BorderRadius.vertical(top: Radius.circular(16)),
  //                     boxShadow: [
  //                       BoxShadow(
  //                         color: Colors.grey.withOpacity(0.3),
  //                         spreadRadius: 2,
  //                         blurRadius: 8,
  //                         offset: const Offset(0, -2),
  //                       ),
  //                     ],
  //                   ),
  //                   child: Column(
  //                     children: [
  //                       Center(
  //                         child: Container(
  //                           decoration: BoxDecoration(
  //                             color: Theme.of(context)
  //                                 .bottomSheetTheme
  //                                 .dragHandleColor,
  //                             borderRadius:
  //                                 const BorderRadius.all(Radius.circular(10)),
  //                           ),
  //                           height: 6,
  //                           width: 40,
  //                           margin: const EdgeInsets.fromLTRB(0, 15, 0, 5),
  //                         ),
  //                       ),
  //                       4.heightBox,
  //                       Align(
  //                         alignment: Alignment.topLeft,
  //                         child: TextButton(
  //                             onPressed: () {
  //                               context.pop();
  //                               // Navigator.of(context).pop();
  //                               // widget.onClosePress();
  //                             },
  //                             child: Text("cancel".tr(),
  //                                 style: Theme.of(context)
  //                                     .textTheme
  //                                     .bodySmall!
  //                                     .copyWith(
  //                                       fontWeight: FontWeight.w900,
  //                                       color: Colors.blue.shade800,
  //                                     ))),
  //                       ),
  //                       12.heightBox,
  //                       Column(
  //                         mainAxisSize: MainAxisSize.min,
  //                         children: [
  //                           // Location Inputs
  //
  //                           Container(
  //                             decoration: BoxDecoration(
  //                               color: Colors.white,
  //                               borderRadius: BorderRadius.circular(10),
  //                               boxShadow: [
  //                                 BoxShadow(
  //                                   color: Colors.grey.withOpacity(0.1),
  //                                   spreadRadius: 1,
  //                                   blurRadius: 4,
  //                                   offset: const Offset(0, 1),
  //                                 ),
  //                               ],
  //                             ),
  //                             child: Column(
  //                               children: [
  //                                 // From location
  //                                 Padding(
  //                                   padding: const EdgeInsets.all(12),
  //                                   child: Row(
  //                                     children: [
  //                                       Expanded(
  //                                         flex: 1,
  //                                         child: Text(
  //                                           'direction_from'.tr(),
  //                                           style: TextStyle(
  //                                             color: kLightCommonInputHintText,
  //                                             fontSize: 17,
  //                                             fontWeight: FontWeight.normal,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                       const SizedBox(width: 8),
  //                                       Expanded(
  //                                         flex: 4,
  //                                         child: Text(
  //                                           'label_my_location'.tr(),
  //                                           style: Theme.of(context)
  //                                               .textTheme
  //                                               .titleSmall
  //                                               ?.copyWith(
  //                                                 color: HexColor.fromHex(
  //                                                     "#235DE3"),
  //                                                 fontSize: 18,
  //                                                 fontWeight: FontWeight.normal,
  //                                               ),
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 ),
  //                                 const Divider(
  //                                   height: 1,
  //                                   color: Colors.grey,
  //                                 ),
  //                                 // To location
  //                                 Padding(
  //                                   padding: const EdgeInsets.all(12),
  //                                   child: Row(
  //                                     children: [
  //                                       Expanded(
  //                                         flex: 1,
  //                                         child: Text(
  //                                           'To:',
  //                                           style: TextStyle(
  //                                             color: kLightCommonInputHintText,
  //                                             fontSize: 17,
  //                                             fontWeight: FontWeight.normal,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                       const SizedBox(width: 8),
  //                                       Expanded(
  //                                         flex: 4,
  //                                         child: Text(
  //                                           '${widget.items.photoAlbumName}',
  //                                           style: Theme.of(context)
  //                                               .textTheme
  //                                               .titleSmall
  //                                               ?.copyWith(
  //                                                 color: HexColor.fromHex(
  //                                                     "#444548"),
  //                                                 fontWeight: FontWeight.normal,
  //                                                 fontSize: 18,
  //                                               ),
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                           const SizedBox(height: 20),
  //
  //                           // GO Button
  //                           Align(
  //                             alignment: Alignment.bottomRight,
  //                             child: ElevatedButton(
  //                               onPressed: () {
  //                                 // Implement navigation logic
  //                                 setState(() {
  //                                   isShowSteps = true;
  //                                 });
  //                               },
  //                               style: ElevatedButton.styleFrom(
  //                                 backgroundColor: HexColor.fromHex("#34C759"),
  //                                 foregroundColor: Colors.white,
  //                                 padding: const EdgeInsets.symmetric(
  //                                     vertical: 24, horizontal: 24),
  //                                 shape: RoundedRectangleBorder(
  //                                   borderRadius: BorderRadius.circular(8),
  //                                 ),
  //                               ),
  //                               child: Text(
  //                                 'label_go'.tr(),
  //                                 style: TextStyle(
  //                                   fontSize: 20,
  //                                   fontWeight: FontWeight.bold,
  //                                 ),
  //                               ),
  //                             ),
  //                           ),
  //
  //                           const SizedBox(height: 20),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 );
  //               },
  //             ),
  //
  //             if (isShowSteps)
  //               DraggableScrollableSheet(
  //                 controller: directionSheetController,
  //                 maxChildSize: .5,
  //                 initialChildSize: .45,
  //                 minChildSize: 0.35,
  //                 snapSizes: const [0.35, 0.45, .5],
  //                 snap: true,
  //                 builder: (BuildContext context,
  //                     ScrollController scrollController) {
  //                   return Container(
  //                     clipBehavior: Clip.hardEdge,
  //                     decoration: BoxDecoration(
  //                       color:
  //                           Theme.of(context).bottomSheetTheme.backgroundColor,
  //                       borderRadius: const BorderRadius.only(
  //                         topLeft: Radius.circular(25),
  //                         topRight: Radius.circular(25),
  //                       ),
  //                     ),
  //                     child: Column(
  //                       mainAxisSize: MainAxisSize.max,
  //                       children: [
  //                         Container(
  //                           margin: const EdgeInsets.symmetric(
  //                               vertical: 16, horizontal: 20),
  //                           child: Row(
  //                             children: [
  //                               Expanded(
  //                                 child: Text("${widget.items.photoAlbumName}",
  //                                     maxLines: 1,
  //                                     style: Theme.of(context)
  //                                         .textTheme
  //                                         .titleSmall
  //                                         ?.copyWith(fontSize: 18)),
  //                               ),
  //                               InkWell(
  //                                 onTap: () {
  //                                   if (widget.items.albumLocation == 0) {
  //                                     context.pushReplacementNamed(
  //                                         DirectionsOutdoorScreen.name,
  //                                         extra: siteDetailData,
  //                                         pathParameters: {
  //                                           'lat': widget.lat,
  //                                           "lng": widget.lng
  //                                         });
  //                                   } else {
  //                                     context.pop();
  //                                   }
  //                                 },
  //                                 child: Text(
  //                                   'btn_txt_done'.tr(),
  //                                   style: Theme.of(context)
  //                                       .textTheme
  //                                       .titleSmall
  //                                       ?.copyWith(
  //                                           color: HexColor.fromHex("#235DE3"),
  //                                           fontSize: 14),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                         4.heightBox,
  //                         const Divider(
  //                           height: 1,
  //                         ),
  //                         Expanded(
  //                           child: ListView.builder(
  //                               itemCount: steps.length,
  //                               itemBuilder: (context, index) {
  //                                 return Padding(
  //                                   padding: EdgeInsets.only(
  //                                       bottom: 8.0,
  //                                       left: screenWidth * 0.25,
  //                                       right: 8.0),
  //                                   child: Column(
  //                                     children: [
  //                                       StepsListItem(listItem: steps[index]),
  //
  //                                       2.heightBox,
  //                                       //const Divider(),
  //                                     ],
  //                                   ),
  //                                 );
  //                               }),
  //                         )
  //                       ],
  //                     ),
  //                   );
  //                 },
  //               ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  void fetchDirections() {
    polylines.clear();
    polylineCoordinates.clear();
    steps.clear();

    context.read<DirectionScreenBloc>().add(GetDirectionEvent(GetStepParams(
        originLat: widget.lat,
        originLng: widget.lng,
        destLat: widget.items.latitude!,
        destLng: widget.items.longitude!,
        mode: _modeMap[selectedIndex] ?? 'walking')));

    context
        .read<DirectionScreenBloc>()
        .add(SitePreviewGetDataEvent(widget.items.tmoSiteId!.toInt()));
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

  @override
  void dispose() {
    _timer?.cancel();
    mainSheetController.dispose();
    super.dispose();
  }
}
