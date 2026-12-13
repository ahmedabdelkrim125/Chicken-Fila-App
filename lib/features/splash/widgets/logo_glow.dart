import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class LogoGlow extends StatelessWidget {
  final double size;
  final double appear;
  final double pulse;

  const LogoGlow({
    super.key,
    required this.size,
    required this.appear,
    required this.pulse,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final wave = 1 + 0.06 * sin(pulse * 2 * pi);
    final opacity = (0.45 * appear).clamp(0.0, 1.0);

    return Transform.scale(
      scale: (0.6 + 0.4 * appear) * wave,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              palette.accent.withValues(alpha: opacity),
              palette.primary.withValues(alpha: opacity * 0.35),
              palette.primary.withValues(alpha: 0),
            ],
            stops: const [0, 0.55, 1],
          ),
        ),
      ),
    );
  }
}
