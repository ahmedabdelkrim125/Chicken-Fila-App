import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';
import '../../../core/theme/app_colors.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppImages.splashBackground, fit: BoxFit.cover),
          if (context.isDarkMode)
            ColoredBox(
              color: palette.splashBackground.withValues(alpha: 0.82),
            ),
        ],
      ),
    );
  }
}
