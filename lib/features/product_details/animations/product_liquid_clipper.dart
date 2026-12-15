import 'dart:math' as math;
import 'package:flutter/material.dart';

class ProductLiquidClipper extends CustomClipper<Path> {
  final Offset origin;
  final double progress;

  const ProductLiquidClipper(this.origin, this.progress);

  @override
  Path getClip(Size size) {
    if (progress >= 0.999) {
      return Path()..addRect(Offset.zero & size);
    }

    final radius = [
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((p) => (p - origin).distance).reduce(math.max);

    final path = Path();
    final wave = math.sin(progress * math.pi);

    for (var i = 0; i <= 100; i++) {
      final angle = i / 100 * math.pi * 2;
      final distortion = 1 +
          wave * 0.065 * math.sin(angle * 5 + progress * 5) +
          wave * 0.035 * math.cos(angle * 3 - progress * 4);

      final point = origin + Offset.fromDirection(
        angle,
        radius * progress * 1.12 * distortion,
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    return path..close();
  }

  @override
  bool shouldReclip(ProductLiquidClipper oldClipper) {
    return progress != oldClipper.progress || origin != oldClipper.origin;
  }
}
