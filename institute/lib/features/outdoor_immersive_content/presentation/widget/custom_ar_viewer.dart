
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';
import './ar_camera_fixed.dart';
import 'image_annotation.dart';

class CustomArViewer extends StatefulWidget {
  final List<ImageAnnotation> annotations;
  final Widget Function(BuildContext, ImageAnnotation) annotationBuilder;
  final double maxVisibleDistance;
  final Function(bool)? onTargetMatch;

  const CustomArViewer({
    super.key,
    required this.annotations,
    required this.annotationBuilder,
    this.maxVisibleDistance = 500,
    this.onTargetMatch,
  });

  @override
  State<CustomArViewer> createState() => _CustomArViewerState();
}

class _CustomArViewerState extends State<CustomArViewer> {
  double _heading = 0.0;
  double _pitch = 0.0;
  Position? _currentPosition;
  bool _lastMatchState = false;

  StreamSubscription? _compassSubscription;
  StreamSubscription? _positionSubscription;
  StreamSubscription? _accelerometerSubscription;

  // Approximate FOV for standard phone cameras
  final double _hFov = 60.0;
  final double _vFov = 40.0;

  @override
  void initState() {
    super.initState();
    _initSensors();
  }

  void _initSensors() {
    // 1. Compass for Heading
    _compassSubscription = FlutterCompass.events?.listen((event) {
      if (mounted) {
        setState(() {
          _heading = event.heading ?? 0.0;
        });
      }
    });

    // 2. Geolocator for Position
    _fetchInitialPosition();
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 1,
      ),
    ).listen((position) {
      if (mounted) {
        setState(() {
          _currentPosition = position;
        });
      }
    });

    // 3. Accelerometer for Pitch (vertical tilt)
    _accelerometerSubscription = accelerometerEventStream().listen((event) {
      if (mounted) {
        // Calculate pitch in degrees from accelerometer
        // pitch = atan2(-x, sqrt(y*y + z*z))
        double p = atan2(-event.x, sqrt(event.y * event.y + event.z * event.z));
        setState(() {
          _pitch = p * (180 / pi);
        });
      }
    });
  }

  @override
  void dispose() {
    _compassSubscription?.cancel();
    _positionSubscription?.cancel();
    _accelerometerSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final hPixelsPerDegree = width / _hFov;
        final vPixelsPerDegree = height / _vFov;

        return Stack(
          children: [
            // AR Camera Background (using our fixed version to avoid dispose bugs)
            ArCameraFixed(
              onCameraError: (error) => debugPrint("ArCameraFixed Error: $error"),
              onCameraSuccess: () => debugPrint("ArCameraFixed Success"),
            ),

            if (_currentPosition == null)
              const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: Colors.white),
                    SizedBox(height: 16),
                    Text(
                      "Waiting for location fix...",
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              )
            else ...[
              // Markers Overlay
              ...() {
                // 1. Pre-calculate data for all annotations to decide on selective rendering
                final processed = widget.annotations.map((annotation) {
                  final distance = Geolocator.distanceBetween(
                    _currentPosition!.latitude,
                    _currentPosition!.longitude,
                    annotation.position.latitude,
                    annotation.position.longitude,
                  );
                  final bearing = Geolocator.bearingBetween(
                    _currentPosition!.latitude,
                    _currentPosition!.longitude,
                    annotation.position.latitude,
                    annotation.position.longitude,
                  );
                  double deltaAngle = (bearing - _heading + 540) % 360 - 180;

                  // Within horizontal FOV and distance
                  final bool inFov = deltaAngle.abs() <= (_hFov / 1.5) && distance <= widget.maxVisibleDistance;
                  // "Matched" if very close to center (e.g., within 10 degrees)
                  final bool isMatched = inFov && deltaAngle.abs() < 10;

                  return {
                    'annotation': annotation,
                    'distance': distance,
                    'bearing': bearing,
                    'deltaAngle': deltaAngle,
                    'inFov': inFov,
                    'isMatched': isMatched,
                  };
                }).toList();

                final hasMatched = processed.any((item) => item['isMatched'] as bool);
                final hasAnyInFov = processed.any((item) => item['inFov'] as bool);

                if (hasMatched != _lastMatchState) {
                  _lastMatchState = hasMatched;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    widget.onTargetMatch?.call(hasMatched);
                  });
                }

                // 2. Filter and Render
                return [
                  ...processed.where((item) {
                    final inFov = item['inFov'] as bool;
                    final isMatched = item['isMatched'] as bool;

                    // If something is matched, ONLY show matched ones.
                    if (hasMatched) return isMatched;
                    // Otherwise show everyone in FOV
                    return inFov;
                  }).map((item) {
                    final annotation = item['annotation'] as ImageAnnotation;
                    final distance = item['distance'] as double;
                    final bearing = item['bearing'] as double;
                    final deltaAngle = item['deltaAngle'] as double;

                    final dx = (width / 2) + (deltaAngle * hPixelsPerDegree);
                    final dy = (height / 2) + (_pitch * vPixelsPerDegree);

                    return Positioned(
                      key: ValueKey(annotation.uid),
                      left: dx - 100,
                      top: dy - 125,
                      child: SizedBox(
                        width: 200,
                        height: 250,
                        child: widget.annotationBuilder(context,annotation..distanceFromUser = distance..azimuth = bearing),
                      ),
                    );
                  }),

                  // 3. Show "Please look around" if nothing is in FOV
                  if (!hasAnyInFov && widget.annotations.isNotEmpty)
                    Center(
                      child: Card(
                        color: Colors.white.withOpacity(0.9),
                        elevation: 8,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          child: Text(
                            "Please look around to find content",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                ];
              }(),
            ],
          ],
        );
      },
    );
  }

  Future<void> _fetchInitialPosition() async {
    try {
      Position? position = await Geolocator.getLastKnownPosition();
      if (position != null && mounted) {
        setState(() => _currentPosition = position);
      }

      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
        timeLimit: const Duration(seconds: 5),
      );
      if (mounted) {
        setState(() => _currentPosition = position);
      }
    } catch (e) {
      debugPrint("Error fetching initial position: $e");
    }
  }
}
