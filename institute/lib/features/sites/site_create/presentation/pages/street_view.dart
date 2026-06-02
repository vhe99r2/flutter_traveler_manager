import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StreetViewPopup extends StatefulWidget {
  final LatLng location;

  const StreetViewPopup({super.key, required this.location});

  @override
  State<StreetViewPopup> createState() => _StreetViewPopupState();
}

class _StreetViewPopupState extends State<StreetViewPopup> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    final String streetViewUrl = "https://www.google.com/maps/@30.6806784,76.7197184,14z?entry=ttu&g_ep=EgoyMDI1MDcwNi4wIKXMDSoASAFQAw%3D%3D";
    // final String streetViewUrl = 'https://www.google.com/maps/@?api=AIzaSyB4UlSphvmd7xowxRTrVIwrBZJj5F2gsXs&map_action=pano&viewpoint=${widget.location.latitude},${widget.location.longitude}';

    // 'https://www.google.com/maps/embed/v1/streetview'
    //     '?key=AIzaSyB4UlSphvmd7xowxRTrVIwrBZJj5F2gsXs'
    //     '&location=${widget.location.latitude},${widget.location.longitude}'
    //     '&heading=0&pitch=0&fov=80';
print(streetViewUrl);
    // final String streetViewUrl =
    //     'https://www.google.com/maps?api=AIzaSyB4UlSphvmd7xowxRTrVIwrBZJj5F2gsXs&map_action=pano&viewpoint=${widget.location.latitude},${widget.location.longitude}';

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(streetViewUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: Colors.transparent,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // WebView
            Positioned.fill(
              child: WebViewWidget(controller: _controller),
            ),
            // Top blurred app bar with close button
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: Colors.black.withOpacity(0.2),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(Icons.close, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
