import 'package:flutter/material.dart';

class HomeBannerClipper extends CustomClipper<Path> {
  final double radius;
  final double depth;

  const HomeBannerClipper({required this.radius, required this.depth});

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, radius)
      ..quadraticBezierTo(0, 0, radius, 0)
      ..quadraticBezierTo(size.width / 2, depth * 2, size.width - radius, 0)
      ..quadraticBezierTo(size.width, 0, size.width, radius)
      ..lineTo(size.width, size.height - radius)
      ..quadraticBezierTo(
        size.width,
        size.height,
        size.width - radius,
        size.height,
      )
      ..lineTo(radius, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - radius)
      ..close();
  }

  @override
  bool shouldReclip(covariant HomeBannerClipper oldClipper) {
    return oldClipper.radius != radius || oldClipper.depth != depth;
  }
}
