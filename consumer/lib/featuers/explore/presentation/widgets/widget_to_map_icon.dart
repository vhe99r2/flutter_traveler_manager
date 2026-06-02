import 'dart:async';
import 'dart:convert';
import 'dart:ui';


import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

extension ToBitDescription on Widget {
  Future<BitmapDescriptor> toBitmapDescriptor({Size? logicalSize, Size? imageSize, Duration waitToRender = const Duration(milliseconds: 300), TextDirection textDirection = TextDirection.ltr}) async {
    final widget = RepaintBoundary(
      child: MediaQuery(data: const MediaQueryData(), child: Directionality(textDirection: textDirection, child: this)),
    );
    final pngBytes = await createImageFromWidget(widget, waitToRender: waitToRender, logicalSize: logicalSize, imageSize: imageSize);
    return BitmapDescriptor.fromBytes(pngBytes);
  }
}

/// Creates an image from the given widget by first spinning up an element and render tree,
/// waiting [waitToRender] to render the widget that takes time like network and asset images.
/// The final image will be of size [imageSize] and the widget will be layout, ... with the given [logicalSize].
/// By default, the value of [imageSize] and [logicalSize] will be calculated from the app main window.

Future<Uint8List> createImageFromWidget(Widget widget, {Size? logicalSize, required Duration waitToRender, Size? imageSize}) async {
  final RenderRepaintBoundary repaintBoundary = RenderRepaintBoundary();
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  logicalSize ??= view.physicalSize / view.devicePixelRatio;
  imageSize ??= view.physicalSize;

  final RenderView renderView = RenderView(
    view: view,
    child: RenderPositionedBox(alignment: Alignment.center, child: repaintBoundary),
    configuration: ViewConfiguration(
      devicePixelRatio: view.devicePixelRatio,
      physicalConstraints: const BoxConstraints(maxWidth: 80, maxHeight: 60),
      logicalConstraints: BoxConstraints(maxWidth: imageSize.width, maxHeight: imageSize.height),
    ),
  );

  final PipelineOwner pipelineOwner = PipelineOwner();
  final BuildOwner buildOwner = BuildOwner(focusManager: FocusManager());

  pipelineOwner.rootNode = renderView;
  renderView.prepareInitialFrame();

  final RenderObjectToWidgetElement<RenderBox> rootElement = RenderObjectToWidgetAdapter<RenderBox>(
    container: repaintBoundary,
    child: widget,
  ).attachToRenderTree(buildOwner);

  buildOwner.buildScope(rootElement);

  await Future.delayed(waitToRender);

  buildOwner.buildScope(rootElement);
  buildOwner.finalizeTree();

  pipelineOwner.flushLayout();
  pipelineOwner.flushCompositingBits();
  pipelineOwner.flushPaint();

  final ui.Image image = await repaintBoundary.toImage(pixelRatio: imageSize.width / logicalSize.width);
  final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);

  return byteData!.buffer.asUint8List();
}





// extension ToBitDescription on Widget {
//   Future<BitmapDescriptor> toBitmapDescriptor({Size? logicalSize, Size? imageSize, Duration waitToRender = const Duration(milliseconds: 300), TextDirection textDirection = TextDirection.ltr}) async {
//     final widget = RepaintBoundary(
//       child: MediaQuery(data: const MediaQueryData(), child: Directionality(textDirection: TextDirection.ltr, child: this)),
//     );
//     final pngBytes = await createImageFromWidget(widget, waitToRender: waitToRender, logicalSize: logicalSize, imageSize: imageSize);
//     return BitmapDescriptor.fromBytes(pngBytes);
//   }
// }

// Future<Uint8List> createImageFromWidget(Widget widget, {Size? logicalSize, required Duration waitToRender, Size? imageSize}) async {
//   final RenderRepaintBoundary repaintBoundary = RenderRepaintBoundary();
//   //final view = ui.PlatformDispatcher.instance.views.first;
//   final view = WidgetsBinding.instance.platformDispatcher.views.first;
//   logicalSize ??= view.physicalSize / view.devicePixelRatio;
//   imageSize ??= view.physicalSize;
//
//   // assert(logicalSize.aspectRatio == imageSize.aspectRatio);
//
//   final RenderView renderView = RenderView(
//     view: view,
//     child: RenderPositionedBox(alignment: Alignment.center, child: repaintBoundary),
//     configuration: ViewConfiguration(
//       physicalConstraints:  const BoxConstraints(maxWidth: 80,maxHeight:100),
//       logicalConstraints: BoxConstraints(maxWidth: imageSize.width,maxHeight: imageSize.height),
//       devicePixelRatio: 1.0,
//     ),
//   );
//
//   final PipelineOwner pipelineOwner = PipelineOwner();
//   final BuildOwner buildOwner = BuildOwner(focusManager: FocusManager());
//
//   pipelineOwner.rootNode = renderView;
//   renderView.prepareInitialFrame();
//
//   final RenderObjectToWidgetElement<RenderBox> rootElement = RenderObjectToWidgetAdapter<RenderBox>(
//     container: repaintBoundary,
//     child: widget,
//   ).attachToRenderTree(buildOwner);
//
//   buildOwner.buildScope(rootElement);
//
//   await Future.delayed(waitToRender);
//
//   buildOwner.buildScope(rootElement);
//   buildOwner.finalizeTree();
//
//   pipelineOwner.flushLayout();
//   pipelineOwner.flushCompositingBits();
//   pipelineOwner.flushPaint();
//
//   final ui.Image image = await repaintBoundary.toImage(pixelRatio: imageSize.width / logicalSize.width);
//   final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
//
//   return byteData!.buffer.asUint8List();
// }



Future<BitmapDescriptor> createCustomMarkerBitmap(String imagePath) async {
  // Load the image
  //final ui.Image image = await _loadImage(imagePath);
  final ui.Image image = await _loadImageFromUrl("https://images.unsplash.com/photo-1706385944330-75c114741fa1?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&dl=christian-lue-UvQ7-p5M7L4-unsplash.jpg");

  https://images.unsplash.com/photo-1570646192295-4374691d97e2?dpr=2&h=200&w=120&auto=format&fit=crop&q=60&ixid=M3wxMjA3fDB8MXxhbGx8fHx8fHx8fHwxNzIyOTMxMjU1fA&ixlib=rb-4.0.3
  // Create a picture recorder
  final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(pictureRecorder);

  // Define sizes
  final double markerWidth = 150;
  final double markerHeight = 150;
  final double imageSize = 60;

  // Draw the marker shape
  final Paint paint = Paint()..color = Colors.black87;
  final Path path = Path()
    ..moveTo(markerWidth / 2, markerHeight)
    ..cubicTo(markerWidth / 4, markerHeight * 3 / 4, 0, markerHeight / 2, markerWidth / 2, 0)
    ..cubicTo(markerWidth, markerHeight / 2, markerWidth * 4 / 5, markerHeight * 3 / 4, markerWidth / 2, markerHeight)
    ..close();
  canvas.drawPath(path, paint);

  // Draw the image
  final Rect rect = Rect.fromLTWH(
      (markerWidth - imageSize) / 2,
      3,
      imageSize,
      imageSize
  );
  canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      rect,
      Paint()
  );

  // Convert to image
  final ui.Image markerAsImage = await pictureRecorder.endRecording().toImage(
    markerWidth.toInt(),
    markerHeight.toInt(),
  );

  // Convert to bytes
  final ByteData? byteData = await markerAsImage.toByteData(format: ui.ImageByteFormat.png);
  final Uint8List uint8List = byteData!.buffer.asUint8List();

  return BitmapDescriptor.fromBytes(uint8List);
}

Future<ui.Image> _loadImage(String assetPath) async {
  final ByteData data = await rootBundle.load(assetPath);
  final Completer<ui.Image> completer = Completer();
  ui.decodeImageFromList(data.buffer.asUint8List(), (ui.Image img) {
    completer.complete(img);
  });
  return completer.future;
}

Future<ui.Image> _decodeImage(Uint8List bytes) async {
  final Completer<ui.Image> completer = Completer();
  ui.decodeImageFromList(bytes, (ui.Image img) {
    completer.complete(img);
  });
  return completer.future;
}

Future<BitmapDescriptor> drawCanvasMarker({
  required Uint8List profileImageBytes,
  required Uint8List circleIconBytes,
  Size size = const Size(100, 100),
  Size profileSize = const Size(64, 64),
}) async {
  final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(pictureRecorder);

  // Load images correctly
  final ui.Image circleBackground = await _decodeImage(circleIconBytes);
  final ui.Image profileImage = await _decodeImage(profileImageBytes);

  // 1. Draw the background circle icon
  canvas.drawImageRect(
    circleBackground,
    Rect.fromLTWH(0, 0, circleBackground.width.toDouble(), circleBackground.height.toDouble()),
    Rect.fromLTWH(0, 0, size.width, size.height),
    Paint(),
  );

  // 2. Draw the profile image area
  final double centerLeft = (size.width - profileSize.width) / 2;
  final double centerTop = (size.height - profileSize.height) / 2 - (size.height * 0.05); // Slight upward bias for pin-style icons

  final Rect profileRect = Rect.fromLTWH(centerLeft, centerTop, profileSize.width, profileSize.height);
  final RRect profileRRect = RRect.fromRectAndRadius(profileRect, const Radius.circular(4));

  canvas.save();
  canvas.clipRRect(profileRRect);
  
  canvas.drawImageRect(
    profileImage,
    Rect.fromLTWH(0, 0, profileImage.width.toDouble(), profileImage.height.toDouble()),
    profileRect,
    Paint()..filterQuality = ui.FilterQuality.medium,
  );
  canvas.restore();

  final ui.Image markerAsImage = await pictureRecorder.endRecording().toImage(
    size.width.toInt(),
    size.height.toInt(),
  );

  final ByteData? byteData = await markerAsImage.toByteData(format: ui.ImageByteFormat.png);
  return BitmapDescriptor.fromBytes(byteData!.buffer.asUint8List());
}

Future<ui.Image> _loadImageFromUrl(String url) async {
  final dio = Dio();
  final Response response = await dio.get(
    url,
    options: Options(responseType: ResponseType.bytes),
  );
  //final http.Response response = await http.get(Uri.parse(url));
  final Completer<ui.Image> completer = Completer();
  ui.decodeImageFromList(response.data, (ui.Image img) {
    completer.complete(img);
  });
  return completer.future;
}