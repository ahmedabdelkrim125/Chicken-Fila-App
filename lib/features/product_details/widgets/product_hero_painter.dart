import 'dart:math' as math;

import 'package:flutter/material.dart';

class ProductHeroPainter extends CustomPainter {
  final Animation<double> time;
  final Color ringColor;
  final Color accent;
  final int embers;

  ProductHeroPainter({
    required this.time,
    required this.ringColor,
    required this.accent,
    required this.embers,
  }) : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.5);
    final base = math.min(size.width, size.height) * 0.5;
    final t = time.value;

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    for (var i = 0; i < 3; i++) {
      final phase = (t * 2 + i / 3) % 1;
      ring.color = ringColor.withValues(alpha: 0.3 * (1 - phase));
      canvas.drawCircle(center, base * (0.55 + 0.55 * phase), ring);
    }

    final dot = Paint()..color = accent;
    for (var i = 0; i < 3; i++) {
      final angle = math.pi * 2 * (t * (i + 1) + i / 3);
      final offset = Offset.fromDirection(angle, base * (0.78 + 0.06 * i));
      canvas.drawCircle(center + offset, 3.5 + i, dot);
    }

    for (var i = 0; i < embers; i++) {
      final seed = math.Random(i * 97 + 13);
      final x = size.width * (0.18 + 0.64 * seed.nextDouble());
      final phase = (t * 3 + seed.nextDouble()) % 1;
      final y = size.height * (0.95 - 0.8 * phase);
      final radius = (2 + 3 * seed.nextDouble()) * (1 - phase * 0.5);
      final color = Color.lerp(accent, const Color(0xFFFF6F00), seed.nextDouble());
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()..color = color!.withValues(alpha: 0.85 * (1 - phase)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant ProductHeroPainter oldDelegate) {
    return oldDelegate.embers != embers ||
        oldDelegate.ringColor != ringColor ||
        oldDelegate.accent != accent;
  }
}
