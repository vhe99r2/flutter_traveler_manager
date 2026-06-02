import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo_institution/features/explore/presentation/widgets/widget_to_map_icon.dart';
import 'package:tmo_institution/features/sites/siteMapPreview/presentation/bloc/site_map_preview_bloc.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';

import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/map_utils.dart';
import '../../../../explore/data/models/near_by_location_response.dart';
import '../../../../explore/presentation/widgets/custom_marker.dart';

import '../widgets/SiteMapPreviewModal.dart';

class SiteMapPreviewsScreen extends StatefulWidget {
  static const String name = "SiteMapPreview";

  const SiteMapPreviewsScreen({super.key});

  @override
  State<SiteMapPreviewsScreen> createState() => SiteMapPreviewsScreenState();
}

class SiteMapPreviewsScreenState extends State<SiteMapPreviewsScreen> {
  GoogleMapController? mapController;
  LatLng? _center;
  Position? _currentPosition;
  List<Marker> markerList = <Marker>[];
  List<TmoSiteNearByItems> dataList = [];

  final _debouncer = Debouncer(milliseconds: 1000);
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  bool isSearch = false;
  final DraggableScrollableController sheetController =
      DraggableScrollableController();

  final FocusNode searchFocusNode = FocusNode();
  bool _isSearchFocused = false;

  LatLngBounds worldBounds = LatLngBounds(
    southwest: const LatLng(-85, -180),
    northeast: const LatLng(85, 180),
  );

  @override
  void initState() {
    super.initState();
    _getUserLocation();
    searchFocusNode.addListener(_onFocusChange);
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
// Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }
// Request permission to get the user's location
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.deniedForever) {
      return;
    }
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return;
      }
    }
    context.read<SiteMapPreviewBloc>().add(FetchCurrentLocationEvent());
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

    //print("south: $south, north: $north, west: $west, east: $east");
    return LatLngBounds(
        southwest: LatLng(south!, west!), northeast: LatLng(north!, east!));
  }

  void addMarker(TmoSiteDataItems locationItem) async {
    markerList.clear();
    print("Location data--> ${locationItem.photoAlbumName}");
    final Uint8List? markerIcon =
        await _getBytesFromUrl(locationItem.mainImage ?? "", 100);

    final marker = Marker(
        markerId: MarkerId(locationItem.tmoSiteId.toString()),
        position: LatLng(
            double.parse(locationItem.albumLocation==1
                ? locationItem.indoorLatitude.toString()
                : locationItem.outdoorLatitude.toString()),
            double.parse(locationItem.albumLocation==1
                ? locationItem.indoorLongitude.toString()
                : locationItem.outdoorLongitude.toString())),
        icon: await CustomMarker(imagePath: markerIcon).toBitmapDescriptor(
            logicalSize: const Size(30, 30), imageSize: const Size(60, 60)),
        onTap: () {});

    markerList.add(marker);
    List<LatLng> latLngList = [];
    latLngList.add(LatLng(
        double.parse(locationItem.albumLocation!=0
            ? locationItem.indoorLatitude.toString()
            : locationItem.outdoorLatitude.toString()),
        double.parse(locationItem.albumLocation!=0
            ? locationItem.indoorLongitude.toString()
            : locationItem.outdoorLongitude.toString())));
    if(mounted){
      context
          .read<SiteMapPreviewBloc>()
          .add(AddMarkerBoundEvent(latLngList, _center!, false));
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

  @override
  Widget build(BuildContext context) {
    // throw Exception("Test first exception on crashlytics");

    EasyLoading.instance
      ..backgroundColor = Theme.of(context).dialogBackgroundColor
      ..dismissOnTap = false
      ..progressColor = Theme.of(context).dialogTheme.contentTextStyle?.color
      ..indicatorColor = Theme.of(context).dialogTheme.contentTextStyle?.color
      ..textColor = Theme.of(context).dialogTheme.contentTextStyle?.color;

    return BlocConsumer<SiteMapPreviewBloc, SiteMapPreviewState>(
      listener: (context, state) async {
        if (state is LoadingState) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is FetchCurrentLocationState) {
          EasyLoading.dismiss();
          _center = LatLng(
              state.currentPosition.latitude, state.currentPosition.longitude);
          debugPrint(
              "${state.currentPosition.latitude} lat and lng l  ${state.currentPosition.longitude}");
          addMarker(context.read<SiteMapPreviewBloc>().selectedItem!);
          List<LatLng> latlngList = [];
          latlngList.add(LatLng(_center!.latitude, _center!.longitude));
          latlngList.add(LatLng(_center!.latitude, _center!.longitude));
          context
              .read<SiteMapPreviewBloc>()
              .add(GetShortestRouteEvent(latlngList));
          // openPreviewSheet(context);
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
        } else if (state is AddMarkerLatLngBoundState) {
          EasyLoading.dismiss();
          // mapController?.animateCamera(CameraUpdate.newLatLngBounds(state.latLngBounds, 30));
        } else if (state is RouteLoaded) {
          polylines.clear();
          polylineCoordinates.clear();
          List<PointLatLng> result =
              polylinePoints.decodePolyline(state.shortestRoute);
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
          //print(result);
        }
      },
      builder: (context, state) {
        if (state is LoadingState) {

        } else if (state is FetchCurrentLocationState) {
          _center = LatLng(
              state.currentPosition.latitude, state.currentPosition.longitude);

          worldBounds = LatLngBounds(
            southwest: _center!,
            northeast: _center!,
          );

          mapController?.animateCamera(
            CameraUpdate.newLatLngBounds(worldBounds, 10),
          );

          debugPrint(
              "${_center?.latitude} lat and lng b  ${_center?.longitude}");

        } else if (state is AddMarkerLatLngBoundState) {
          mapController?.animateCamera(
              CameraUpdate.newLatLngBounds(state.latLngBounds, 50));
        } else if (state is OnAddTapMarker) {
          markerList.add(state.marker);
        } else if (state is DataFetchFail) {
        } else if (state is GetNearBySitesSuccessState) {
          markerList.clear();
          if (state.nearbyLocation.isNotEmpty) {
            isSearch = false;
            // addMarker(state.nearbyLocation);
          } else {
            dataList.clear();
            EasyLoading.dismiss();
          }
        } else if (state is GetSearchSitesSuccessState) {
          markerList.clear();
          if (state.nearbyLocation.isNotEmpty) {
            // EasyLoading.show(status: 'Loading...'.tr());
            isSearch = true;
            // addMarker(state.nearbyLocation);
            dataList.clear();
            dataList.addAll(state.nearbyLocation);
          } else {
            dataList.clear();
          }
        }
        return mainUi(context);
      },
    );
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
        body: _center == null
            ? const Center()
            : SizedBox(
                height: double.infinity,
                child: Stack(children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.60,
                    width: double.infinity,
                    child: GoogleMap(
                      myLocationEnabled: false,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      // style: Theme.of(context).appBarTheme.backgroundColor == Colors.white?MapUtils.mapStyleWhite:MapUtils.mapStyleDark,
                      style: MapUtils.mapStyleWhite,
                      onMapCreated: _onMapCreated,
                      initialCameraPosition: CameraPosition(
                        target: _center!,
                        zoom: 5.0,
                      ),
                      markers: markerList.toSet(),
                      polylines: Set<Polyline>.of(polylines.values),
                    ),
                  ),
                  DraggableScrollableSheet(
                      minChildSize: 0.45,
                      initialChildSize: .5,
                      maxChildSize: 0.52,
                      snap: false,
                      controller: sheetController,
                      builder: (BuildContext context, scrollController) {
                        return SiteMapPreviewModal(
                          data: context.read<SiteMapPreviewBloc>().selectedItem!,
                          latlng: _center,
                          onClosePress: () {
                            context.pop();
                          },
                        );
                      })
                ]),
              ),
      ),
    );
  }

  @override
  void dispose() {
    searchFocusNode.removeListener(_onFocusChange);
    searchFocusNode.dispose();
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
        duration:  Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
