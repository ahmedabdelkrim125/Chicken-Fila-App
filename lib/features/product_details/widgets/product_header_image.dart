import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ProductHeaderImage extends StatelessWidget {
  final String imagePath;
  final Animation<double> animation;

  const ProductHeaderImage({
    super.key,
    required this.imagePath,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          radius: .85,
          colors: [palette.primary, AppColors.primaryDark],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (final factor in [.74, .9])
              FractionallySizedBox(
                heightFactor: factor,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: .14),
                      ),
                    ),
                  ),
                ),
              ),
            AnimatedBuilder(
              animation: animation,
              child: FractionallySizedBox(
                heightFactor: .83,
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
              builder: (_, child) {
                final t = Curves.easeOutCubic.transform(animation.value);
                final arc = math.sin(math.pi * t);

                return Transform.translate(
                  offset: Offset(32 * arc, 110 * (1 - t) - 30 * arc),
                  child: Transform.rotate(
                    angle: -.22 * arc,
                    child: Transform.scale(
                      scale: .45 + .55 * t + .08 * arc,
                      child: child,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
