
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomMarkerHelper {
  static Future<BitmapDescriptor> createCustomMarkerFromWidget(String networkImageUrl) async {
    final widget = Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            Icon(Icons.location_on, size: 50, color: Colors.red),
            Positioned(
              left: 15,
              top: 15,
              child: ClipOval(
                child: Image.network(
                  networkImageUrl,
                  width: 20,
                  height: 20,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 20,
                      height: 20,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );



    final repaintBoundary = RepaintBoundary(child: widget);

    final imageFuture = _widgetToImage(repaintBoundary);
    final ui.Image image = await imageFuture;

    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final Uint8List pngBytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.fromBytes(pngBytes as Uint8List);
  }

  static Future<ui.Image> _widgetToImage(Widget widget) async {

    final repaintBoundary = RenderRepaintBoundary();

    final view = ui.PlatformDispatcher.instance.views.first;
    final pipelineOwner = PipelineOwner();
    final buildOwner = BuildOwner(focusManager: FocusManager());

    final rootNode = RenderView(
      view: view,
      configuration: const ViewConfiguration(
        physicalConstraints: BoxConstraints(maxWidth: 80, maxHeight: 60),
        logicalConstraints: BoxConstraints(maxWidth: 20, maxHeight:20),
        devicePixelRatio: 1.0,
      ),
      child: RenderPositionedBox(child: repaintBoundary),
    );

    pipelineOwner.rootNode = rootNode;

    final rootElement = RenderObjectToWidgetAdapter<RenderBox>(
      container: repaintBoundary,
      child: widget,
    ).attachToRenderTree(buildOwner);

    buildOwner.buildScope(rootElement);
    buildOwner.finalizeTree();

    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();

    return repaintBoundary.toImage(pixelRatio: 1.0);
  }
}