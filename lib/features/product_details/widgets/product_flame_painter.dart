import 'package:flutter/material.dart';

class ProductFlamePainter extends CustomPainter {
  final bool lit;
  final double heat;
  final Color idle;

  const ProductFlamePainter({
    required this.lit,
    required this.heat,
    required this.idle,
  });

  Path _flame(double w, double h) {
    return Path()
      ..moveTo(w * 0.5, 0)
      ..cubicTo(w * 0.98, h * 0.34, w * 1.02, h * 0.68, w * 0.5, h)
      ..cubicTo(-w * 0.02, h * 0.68, w * 0.02, h * 0.34, w * 0.5, 0)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final outer = _flame(size.width, size.height);
    final paint = Paint();
    if (lit) {
      paint.shader = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          const Color(0xFFFFC107),
          Color.lerp(const Color(0xFFFF7043), const Color(0xFFD50000), heat)!,
        ],
      ).createShader(Offset.zero & size);
    } else {
      paint.color = idle;
    }
    canvas.drawPath(outer, paint);

    if (lit) {
      canvas.save();
      canvas.translate(size.width * 0.25, size.height * 0.46);
      canvas.drawPath(
        _flame(size.width * 0.5, size.height * 0.5),
        Paint()..color = Colors.white.withValues(alpha: 0.6),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant ProductFlamePainter oldDelegate) {
    return oldDelegate.lit != lit ||
        oldDelegate.heat != heat ||
        oldDelegate.idle != idle;
  }
}
