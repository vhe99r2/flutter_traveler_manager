import 'package:flutter/material.dart';
import 'package:ar_location_viewer/ar_annotation.dart';
import 'package:ar_location_viewer/ar_location_widget.dart';
import 'package:ar_location_viewer/ar_viewer.dart';

/// Wrapper widget to handle dispose issues from ar_location_viewer package
class ArLocationViewerWrapper extends StatefulWidget {
  final List<ArAnnotation> annotations;
  final AnnotationViewerBuilder? annotationViewerBuilder;
  final double annotationWidth;
  final double annotationHeight;
  final double maxVisibleDistance;
  final Size? frame;
  final ChangeLocationCallback onLocationChange;
  final bool showDebugInfoSensor;
  final double paddingOverlap;
  final double? yOffsetOverlap;
  final Widget? accessory;
  final double minDistanceReload;
  final bool scaleWithDistance;
  final Color? markerColor;
  final Color? backgroundRadar;
  final bool showRadar;
  final double? radarWidth;

  const ArLocationViewerWrapper({
    super.key,
    required this.annotations,
    required this.onLocationChange,
    this.annotationViewerBuilder,
    this.annotationWidth = 200,
    this.annotationHeight = 75,
    this.maxVisibleDistance = 1500,
    this.frame,
    this.showDebugInfoSensor = true,
    this.paddingOverlap = 5,
    this.yOffsetOverlap,
    this.accessory,
    this.minDistanceReload = 50,
    this.scaleWithDistance = true,
    this.markerColor,
    this.backgroundRadar,
    this.showRadar = true,
    this.radarWidth,
  });

  @override
  State<ArLocationViewerWrapper> createState() => _ArLocationViewerWrapperState();
}

class _ArLocationViewerWrapperState extends State<ArLocationViewerWrapper> {
  @override
  void dispose() {
    // Wrap dispose to catch any errors from child widgets
    try {
      super.dispose();
    } catch (e) {
      debugPrint('Error during dispose: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ArLocationWidget(
      annotations: widget.annotations,
      frame: widget.frame ?? const Size(100, 75),
      onLocationChange: widget.onLocationChange,
      annotationWidth: widget.annotationWidth,
      annotationHeight: widget.annotationHeight,
      maxVisibleDistance: widget.maxVisibleDistance,
      showDebugInfoSensor: widget.showDebugInfoSensor,
      paddingOverlap: widget.paddingOverlap,
      yOffsetOverlap: widget.yOffsetOverlap,
      minDistanceReload: widget.minDistanceReload,
      tooFarAnnotationsMessage: 'Please looking around to find content',
      annotationViewerBuilder: widget.annotationViewerBuilder ?? (BuildContext context, ArAnnotation annotation) {
        return Container(
          color: Colors.blue.withValues(alpha: 0.5),
          child: const Center(
            child: Text(''),
          ),
        );
      },
    );
  }
}

