import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class OnboardingDots extends StatelessWidget {
  final int count;
  final int index;
  final double progress;

  const OnboardingDots({
    super.key,
    required this.count,
    required this.index,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(count, (i) {
          final active = i == index;
          final fill = i < index ? 1.0 : (active ? progress : 0.0);

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            width: active ? 32.w : 9.w,
            height: 9.w,
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(9.w),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9.w),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: fill.clamp(0.0, 1.0),
                  heightFactor: 1,
                  child: ColoredBox(color: palette.primary),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
