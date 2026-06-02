
import 'package:ar_location_viewer/ar_annotation.dart';
import 'package:ar_location_viewer/ar_location_widget.dart';
import 'package:ar_location_viewer/ar_viewer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'custom_ar_camera.dart';

class ArLocationCustomWidget extends StatefulWidget {
  const ArLocationCustomWidget({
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

  @override
  State<ArLocationCustomWidget> createState() => _ArLocationCustomWidgetState();
}

class _ArLocationCustomWidgetState extends State<ArLocationCustomWidget> {
  bool initCam = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox.expand(
          child: CustomArCamera(
            onCameraError: (String error) {
              initCam = false;
              setState(() {});
            },
            onCameraSuccess: () {
              initCam = true;
              setState(() {});
            },
          ),
        ),
        if (initCam)
          SizedBox.expand(
            child: ArLocationWidget(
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
              annotationViewerBuilder: (BuildContext context, ArAnnotation annotation) {
                if (widget.annotationViewerBuilder != null) {
                  return widget.annotationViewerBuilder!(context, annotation);
                }
                return Container(
                  width: widget.annotationWidth,
                  height: widget.annotationHeight,
                  color: Colors.blue.withOpacity(0.5),
                  child: Center(
                    child: Text(
                       '',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
        if (initCam && widget.accessory != null)
          widget.accessory!,
      ],
    );
  }
}