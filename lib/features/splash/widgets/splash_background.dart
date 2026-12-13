import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.asset(AppImages.splashBackground, fit: BoxFit.cover),
    );
  }
}
