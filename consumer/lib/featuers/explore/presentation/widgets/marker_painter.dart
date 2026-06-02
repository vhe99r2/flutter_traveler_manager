import 'package:flutter/cupertino.dart';

class MarkerPainter extends CustomPainter {
  final Color color;

  MarkerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final Path path = Path()
      ..moveTo(size.width / 2, size.height)
      ..cubicTo(size.width / 5, size.height * 3 / 4, 0, size.height / 2, size.width / 2, 0)
      ..cubicTo(size.width, size.height / 2, size.width * 4 / 5, size.height * 3 / 4, size.width / 2, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}