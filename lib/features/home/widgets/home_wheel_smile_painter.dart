import 'package:flutter/material.dart';

class HomeWheelSmilePainter extends CustomPainter {
  final Color color;

  const HomeWheelSmilePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(size.width / 2, size.height * 1.6, size.width, 0);

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant HomeWheelSmilePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
