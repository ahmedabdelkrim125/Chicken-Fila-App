import 'package:flutter/material.dart';

class HomeWheelBandPainter extends CustomPainter {
  final Color color;
  final double itemWidth;
  final double centerY;
  final double curve;
  final double thickness;

  const HomeWheelBandPainter({
    required this.color,
    required this.itemWidth,
    required this.centerY,
    required this.curve,
    required this.thickness,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (itemWidth <= 0) return;

    final path = Path();
    for (var x = 0.0; x <= size.width + 4; x += 4) {
      final distance = (x - size.width / 2) / itemWidth;
      final y = centerY + distance * distance * curve;
      x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = thickness,
    );
  }

  @override
  bool shouldRepaint(covariant HomeWheelBandPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.itemWidth != itemWidth ||
        oldDelegate.centerY != centerY ||
        oldDelegate.curve != curve ||
        oldDelegate.thickness != thickness;
  }
}
