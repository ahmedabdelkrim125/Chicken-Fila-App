import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class HomeBannerDots extends StatelessWidget {
  final PageController controller;
  final int count;
  final int initialPage;

  const HomeBannerDots({
    super.key,
    required this.controller,
    required this.count,
    required this.initialPage,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final ready =
            controller.hasClients && controller.position.haveDimensions;
        final page = ready ? controller.page!.round() : initialPage;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var index = 0; index < count; index++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: index == page % count ? 22.w : 7.w,
                height: 7.w,
                decoration: BoxDecoration(
                  color: index == page % count
                      ? palette.primary
                      : palette.border,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
          ],
        );
      },
    );
  }
}
