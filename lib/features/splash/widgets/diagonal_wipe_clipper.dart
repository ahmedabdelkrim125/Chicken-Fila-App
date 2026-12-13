import 'package:flutter/material.dart';

class DiagonalWipeClipper extends CustomClipper<Path> {
  final double progress;
  final double slant;

  const DiagonalWipeClipper({required this.progress, required this.slant});

  @override
  Path getClip(Size size) {
    final edge = -slant + (size.width + slant) * progress;
    return Path()
      ..moveTo(0, 0)
      ..lineTo(edge + slant, 0)
      ..lineTo(edge, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant DiagonalWipeClipper oldClipper) {
    return oldClipper.progress != progress || oldClipper.slant != slant;
  }
}
