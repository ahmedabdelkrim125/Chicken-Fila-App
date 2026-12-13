import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';

class LogoLayer extends StatelessWidget {
  final double width;
  final double height;
  final double top;
  final double bottom;

  const LogoLayer({
    super.key,
    required this.width,
    required this.height,
    this.top = 0,
    this.bottom = 1,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      clipper: _BandClipper(top: top, bottom: bottom),
      child: Image.asset(
        AppImages.logo,
        width: width,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}

class _BandClipper extends CustomClipper<Rect> {
  final double top;
  final double bottom;

  const _BandClipper({required this.top, required this.bottom});

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(
      0,
      size.height * top,
      size.width,
      size.height * bottom,
    );
  }

  @override
  bool shouldReclip(covariant _BandClipper oldClipper) {
    return oldClipper.top != top || oldClipper.bottom != bottom;
  }
}
