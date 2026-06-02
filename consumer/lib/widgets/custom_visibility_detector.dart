import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class CustomVisibilityDetector extends StatefulWidget {
  final Widget child;
  final Function(bool isVisible) onVisibilityChanged;

  const CustomVisibilityDetector({
    Key? key,
    required this.child,
    required this.onVisibilityChanged,
  }) : super(key: key);

  @override
  _CustomVisibilityDetectorState createState() =>
      _CustomVisibilityDetectorState();
}

class _CustomVisibilityDetectorState extends State<CustomVisibilityDetector>
    with WidgetsBindingObserver {
  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    _checkVisibility(); // Trigger when screen dimensions change
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _checkVisibility(); // Trigger when the app lifecycle state changes
  }

  void _checkVisibility() {
    final RenderObject? renderObject = _key.currentContext?.findRenderObject();

    if (renderObject is RenderBox && renderObject.attached) {
      final visibility = _isWidgetVisible(renderObject);
      widget.onVisibilityChanged(visibility);
    }
  }

  bool _isWidgetVisible(RenderBox renderBox) {
    final Size size = renderBox.size;
    final Rect widgetRect = renderBox.localToGlobal(Offset.zero) & size;
    final Rect screenRect = Offset.zero & MediaQuery.of(context).size;

    return screenRect.overlaps(widgetRect);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _key,
      child: widget.child,
    );
  }
}
