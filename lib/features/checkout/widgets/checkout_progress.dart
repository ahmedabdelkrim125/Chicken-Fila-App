import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class CheckoutProgress extends StatelessWidget {
  final int step;
  final List<String> labels;

  const CheckoutProgress({super.key, required this.step, required this.labels});

  static const List<IconData> _icons = [
    SolarIconsOutline.mapPoint,
    SolarIconsOutline.billList,
    SolarIconsOutline.checkCircle,
  ];

  Widget _node(BuildContext context, int index) {
    final palette = context.palette;
    final done = index < step;
    final current = index == step;
    final size = current ? 46.w : 38.w;

    return SizedBox(
      width: 64.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        SizedBox(
          height: 46.w,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: current
                    ? AppColors.yellow
                    : done
                    ? palette.primary
                    : palette.surface,
                border: Border.all(
                  color: done || current ? Colors.transparent : palette.border,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.yellow.withValues(
                      alpha: current ? 0.5 : 0,
                    ),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                done ? SolarIconsBold.checkCircle : _icons[index],
                size: 20.w,
                color: current
                    ? AppColors.primaryDark
                    : done
                    ? Colors.white
                    : palette.textSecondary,
              ),
            ),
          ),
        ),
        SizedBox(height: 6.w),
        Text(
          labels[index],
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: current ? FontWeight.w800 : FontWeight.w500,
            color: current ? palette.text : palette.textSecondary,
          ),
        ),
      ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < labels.length; index++) ...[
          if (index > 0)
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 21.w),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  height: 4.w,
                  decoration: BoxDecoration(
                    color: index <= step ? palette.primary : palette.border,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
            ),
          _node(context, index),
        ],
      ],
    );
  }
}
