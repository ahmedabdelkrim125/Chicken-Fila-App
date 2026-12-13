import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';

class LogoPart extends StatelessWidget {
  final double width;
  final double height;
  final double left;
  final double right;
  final double top;
  final double bottom;
  final double dy;
  final double scale;
  final double opacity;

  const LogoPart({
    super.key,
    required this.width,
    required this.height,
    this.left = 0,
    this.right = 1,
    this.top = 0,
    this.bottom = 1,
    this.dy = 0,
    this.scale = 1,
    this.opacity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset(0, dy),
        child: Transform.scale(
          scale: scale,
          child: ClipRect(
            clipper: _PartClipper(
              left: left,
              right: right,
              top: top,
              bottom: bottom,
            ),
            child: Image.asset(
              AppImages.logo,
              width: width,
              height: height,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

class _PartClipper extends CustomClipper<Rect> {
  final double left;
  final double right;
  final double top;
  final double bottom;

  const _PartClipper({
    required this.left,
    required this.right,
    required this.top,
    required this.bottom,
  });

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(
      size.width * left,
      size.height * top,
      size.width * right,
      size.height * bottom,
    );
  }

  @override
  bool shouldReclip(covariant _PartClipper oldClipper) {
    return oldClipper.left != left ||
        oldClipper.right != right ||
        oldClipper.top != top ||
        oldClipper.bottom != bottom;
  }
}
