import 'package:flutter/material.dart';

import 'receipt_ink.dart';

class ReceiptDashPainter extends CustomPainter {
  const ReceiptDashPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ReceiptInk.faded.withValues(alpha: 0.5)
      ..strokeWidth = 1;
    for (var x = 0.0; x < size.width; x += 6) {
      canvas.drawLine(Offset(x, 0), Offset(x + 3, 0), paint);
    }
  }

  @override
  bool shouldRepaint(covariant ReceiptDashPainter oldDelegate) => false;
}

class ReceiptBarcodePainter extends CustomPainter {
  final String seed;

  const ReceiptBarcodePainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = ReceiptInk.ink;
    var x = 0.0;
    var i = 0;
    while (x < size.width) {
      final code = seed.codeUnitAt(i % seed.length) + i * 7;
      final bar = 1.0 + (code % 3);
      if (i.isEven) {
        canvas.drawRect(Rect.fromLTWH(x, 0, bar, size.height), paint);
      }
      x += bar + 1.5;
      i++;
    }
  }

  @override
  bool shouldRepaint(covariant ReceiptBarcodePainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}

class ReceiptEdgeClipper extends CustomClipper<Path> {
  final double tooth;

  const ReceiptEdgeClipper({required this.tooth});

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - tooth);
    var x = size.width;
    var down = true;
    while (x > 0) {
      x = (x - tooth).clamp(0.0, size.width).toDouble();
      path.lineTo(x, size.height - (down ? 0 : tooth));
      down = !down;
    }
    return path..close();
  }

  @override
  bool shouldReclip(covariant ReceiptEdgeClipper oldClipper) {
    return oldClipper.tooth != tooth;
  }
}
