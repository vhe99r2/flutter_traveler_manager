import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_google_street_view/flutter_google_street_view.dart';

class StreetViewDialog extends StatefulWidget {

   final double initialLatitude;
   final double initialLongitude;
   final double initialBearing;
    final double initialTilt;
    final double initialZoom;
   final void Function(double latitude, double longitude,double bearing, double tilt,double zoom)? onLocationSelected;

  const StreetViewDialog({
    super.key,
    this.initialLatitude = 30.682589,
    this.initialLongitude = 76.727100,
    this.initialBearing = 0.0,
    this.initialTilt = 0.0,
    this.initialZoom = 0.0,
    this.onLocationSelected
  });

  @override
  State<StreetViewDialog> createState() => _StreetViewDialogState();
}

class _StreetViewDialogState extends State<StreetViewDialog> {
  late String currentLat;
  late String currentLng;
  late double currentBearing;
  late double currentTilt;
  late double currentZoom;
  String? _cachedHtml;
  StreetViewController? _controller;

  @override
  void initState() {
    super.initState();
    currentLat = widget.initialLatitude.toStringAsFixed(7);
    currentLng = widget.initialLongitude.toStringAsFixed(7);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.45,
      child: Stack(
        children: [
          FlutterGoogleStreetView(
            initPos: LatLng(widget.initialLatitude, widget.initialLongitude),
            initSource: StreetViewSource.outdoor,
            initBearing: widget.initialBearing,
            initTilt: widget.initialTilt,
            initZoom: widget.initialZoom,
            onStreetViewCreated: (controller) {
              setState(() {
                _controller = controller;
              });
            },
            onCameraChangeListener: (camera) {
              if (camera != null) {
                setState(() {
                  currentBearing = camera.bearing ?? 0.0;
                  currentTilt = camera.tilt ?? 0.0;
                  currentZoom = camera.zoom ?? 1.0;
                });
              }
            },
            onPanoramaChangeListener: (location, e) {
              // Doing nothing here. As requested:
              // - Location is selected from Geolocation (passed as initial values).
              // - Only the Bearing is selected from the Street View.
            },
            onPanoramaClickListener: kIsWeb ? null : (orientation, point) {},
            onPanoramaLongClickListener:
                kIsWeb ? null : (orientation, point) {},
            onCloseClickListener: !kIsWeb
                ? null
                : () {
                    print("Receive onCloseClickListener event!");
                    Navigator.pop(context);
                  },
          ),
          Positioned(
            left: 5,
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.close),
              style: IconButton.styleFrom(
                backgroundColor: Colors.black45,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          Positioned(
            right: 5,
            child: IconButton(
              onPressed: () {
                widget.onLocationSelected!( double.parse(currentLat),double.parse(currentLng),currentBearing, currentTilt,currentZoom);
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check),
              style: IconButton.styleFrom(
                backgroundColor: Colors.black45,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
