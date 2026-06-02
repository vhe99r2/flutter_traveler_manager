import 'dart:async';
import 'dart:collection';
import 'dart:ui' as UI;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/map_utils.dart';

import '../core/constant/images.dart';
import '../features/sites/site_create/presentation/pages/street_view.dart';
import '../features/sites/site_create/presentation/widgets/get_loaction_button.dart';

enum LocationSelectionType { none, currentGPS, selectedFromMap }

class LocationServicesComponent extends StatefulWidget {
  final Function() onClickCurrentLocation;
  final Function() onClickMapLocationSelected;
  final Function(LatLng latlng) onClickMapCenter;
  final LatLng? selectedLatlng;
  final LocationSelectionType? selectionType;

  const LocationServicesComponent(
      {super.key,
      required this.onClickCurrentLocation,
      required this.onClickMapLocationSelected,
      required this.onClickMapCenter,
      this.selectionType = LocationSelectionType.currentGPS,
      this.selectedLatlng});

  @override
  State<LocationServicesComponent> createState() =>
      _LocationServicesComponentState();
}

class _LocationServicesComponentState extends State<LocationServicesComponent> {
  static final Completer<GoogleMapController> _controller = Completer();
  GoogleMapController? mapController;
  Timer? _cameraUpdateTimer;
  final int _current = 0;
  late Uint8List pinMarker;

  @override
  void initState() {
    super.initState();
    // Position position = await Geolocator.getCurrentPosition();
    // setState(() {
    //   _center=LatLng(position.latitude, position.longitude);
    // });
    updateMarkerImages();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onClickCurrentLocation();
    });
  }

  initialcameraPosition() {
    print("current lat lng ${widget.selectedLatlng}");
    if (mapController != null) {
      mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(widget.selectedLatlng!, 15));
    }

    return CameraPosition(target: widget.selectedLatlng!, zoom: 15.00);
  }

  updateMarkerImages() async {
    pinMarker = await getBytesFromAsset('assets/icons/location_current_pin.png', 90);
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    UI.Codec codec = await UI.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    UI.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: UI.ImageByteFormat.png))!
        .buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        8.heightBox,
        Text(
          "txt_location_svr_geographic_time_site".tr(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
        ),
        8.heightBox,
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.width - 100,
                child: GoogleMap(
                  mapType: MapType.normal,
                  initialCameraPosition: initialcameraPosition(),
                  zoomControlsEnabled: false,
                  myLocationEnabled: false,
                  myLocationButtonEnabled: false,
                  zoomGesturesEnabled: true,
                  style: MapUtils.mapStyleWhite,
                  onCameraMove: (CameraPosition position) {},

                  onCameraIdle: () {
                    // Cancel any existing timer
                    // if (widget.selectionType== LocationSelectionType.selectedFromMap) {
                    // _cameraUpdateTimer?.cancel();
                    // // Start a 1-second delayed update
                    // _cameraUpdateTimer = Timer(Duration(seconds: 1), () async {
                    //   LatLngBounds? bounds = await mapController?.getVisibleRegion();
                    //   if (bounds != null) {
                    //     final LatLng center = LatLng(
                    //       (bounds.northeast.latitude + bounds.southwest.latitude) / 2,
                    //       (bounds.northeast.longitude + bounds.southwest.longitude) / 2,
                    //     );
                    //    // widget.onClickMapCenter(center);
                    //     print('Updated center after 1s: $center');
                    //   }
                    // });
                    // }
                  },
                  onMapCreated: (GoogleMapController controller) {
                    mapController = controller;
                    if (!_controller.isCompleted) {
                      _controller.complete(controller);
                    }
                    // _controller.complete(controller);
                  },
                  // gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                  //   Factory<PanGestureRecognizer>(() => PanGestureRecognizer()),
                  //   Factory<ScaleGestureRecognizer>(
                  //       () => ScaleGestureRecognizer()),
                  //   Factory<TapGestureRecognizer>(() => TapGestureRecognizer()),
                  //   Factory<VerticalDragGestureRecognizer>(
                  //       () => VerticalDragGestureRecognizer()),
                  // },
                  gestureRecognizers: {
                    Factory<OneSequenceGestureRecognizer>(
                        () => EagerGestureRecognizer()),
                  },
                ),
              ),
              Center(child: SvgPicture.asset(kCurrentLocationPin))
            ],
          ),
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: GetLocationButton(
                titleText: "btn_txt_use_current_gps_location".tr(),
                onClick: () {
                  widget.onClickCurrentLocation();
                },
                cornerRadius: 16,
                showCheckMark: widget.selectionType == LocationSelectionType.currentGPS,
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: GetLocationButton(
                titleText: "btn_txt_use_select_map_location".tr(),
                onClick: () async {
                  try {
                    final LatLngBounds? bounds =
                        await mapController?.getVisibleRegion();
                    if (bounds != null) {
                      final LatLng center = LatLng(
                        (bounds.northeast.latitude +
                                bounds.southwest.latitude) /
                            2,
                        (bounds.northeast.longitude +
                                bounds.southwest.longitude) /
                            2,
                      );
                      widget.onClickMapCenter(center);
                      _cameraUpdateTimer?.cancel();
                    }
                    //  widget.onClickMapLocationSelected();
                  } catch (e) {
                    print(e.toString());
                  }

                  // final LatLng center =
                  //     await controller.getVisibleRegion().then((bounds) {
                  //   return LatLng(
                  //     (bounds.northeast.latitude + bounds.southwest.latitude) /
                  //         2,
                  //     (bounds.northeast.longitude +
                  //             bounds.southwest.longitude) /
                  //         2,
                  //   );
                  // });
                },
                cornerRadius: 16,
                showCheckMark: widget.selectionType == LocationSelectionType.selectedFromMap,
              ),
            )
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  void dispose() {
    _cameraUpdateTimer?.cancel();
    super.dispose();
  }
}
