import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class CheckoutProgress extends StatelessWidget {
  final int step;

  const CheckoutProgress({super.key, required this.step});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            margin: EdgeInsets.symmetric(horizontal: 3.w),
            height: 6.h,
            decoration: BoxDecoration(
              color: index <= step ? palette.primary : palette.border,
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
        );
      }),
    );
  }
}
