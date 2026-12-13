import 'dart:math';

import 'package:flutter/material.dart';

class HomeDialArcPainter extends CustomPainter {
  final Color arcColor;
  final Color activeDotColor;
  final double arcRadius;
  final double topOffset;
  final double verticalScale;

  const HomeDialArcPainter({
    required this.arcColor,
    required this.activeDotColor,
    required this.arcRadius,
    required this.topOffset,
    required this.verticalScale,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    const maxAngle = 1.12;
    const steps = 40;

    final path = Path();
    for (var i = 0; i <= steps; i++) {
      final theta = -maxAngle + (2 * maxAngle * i / steps);
      final x = centerX + sin(theta) * arcRadius;
      final y = topOffset + (1 - cos(theta)) * arcRadius * verticalScale;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final arcPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path, arcPaint);

    // Subtle rotary dial dots along the arc track.
    final tickPaint = Paint()..color = arcColor.withValues(alpha: 0.9);
    for (var i = -4; i <= 4; i++) {
      final theta = i * 0.26;
      final x = centerX + sin(theta) * arcRadius;
      final y = topOffset + (1 - cos(theta)) * arcRadius * verticalScale;
      canvas.drawCircle(Offset(x, y), i == 0 ? 4 : 2.2, i == 0 ? (Paint()..color = activeDotColor) : tickPaint);
    }
  }

  @override
  bool shouldRepaint(covariant HomeDialArcPainter oldDelegate) {
    return oldDelegate.arcColor != arcColor ||
        oldDelegate.activeDotColor != activeDotColor ||
        oldDelegate.arcRadius != arcRadius ||
        oldDelegate.topOffset != topOffset;
  }
}
