import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/utils/responsive_extension.dart';

class SlideImage extends StatelessWidget {
  final String path;
  final double visibility;
  final bool entering;
  final double dirX;

  const SlideImage({
    super.key,
    required this.path,
    required this.visibility,
    required this.entering,
    required this.dirX,
  });

  @override
  Widget build(BuildContext context) {
    final v = visibility.clamp(0.0, 1.0);
    final side = (entering ? dirX : -dirX) * (1 - v);

    return Opacity(
      opacity: entering ? 1 : v,
      child: Transform.translate(
        offset: Offset(side * 90.w, 0),
        child: Transform.rotate(
          angle: side * 0.22,
          child: Transform.scale(
            scale: 0.78 + 0.22 * v,
            child: ClipPath(
              clipper: _CircleRevealClipper(v),
              child: Image.asset(path, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleRevealClipper extends CustomClipper<Path> {
  final double visibility;

  const _CircleRevealClipper(this.visibility);

  @override
  Path getClip(Size size) {
    final radius =
        sqrt(size.width * size.width + size.height * size.height) /
            2 *
            visibility;
    return Path()
      ..addOval(Rect.fromCircle(center: size.center(Offset.zero), radius: radius));
  }

  @override
  bool shouldReclip(covariant _CircleRevealClipper oldClipper) {
    return oldClipper.visibility != visibility;
  }
}