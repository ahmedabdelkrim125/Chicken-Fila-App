import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';

class ProductExtras extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductExtras({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      children: [
        for (final item in controller.extras)
          Builder(
            builder: (context) {
              final active = controller.selectedExtras.contains(item);
              final foreground = active ? Colors.white : palette.text;

              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  controller.toggleExtra(item);
                },
                child: AnimatedScale(
                  scale: active ? 1.04 : 1,
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutBack,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: active ? palette.primary : palette.surface,
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(
                        color: active ? palette.primary : palette.border,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          active
                              ? SolarIconsBold.checkCircle
                              : SolarIconsOutline.addCircle,
                          size: 20.w,
                          color: active ? AppColors.yellow : palette.primary,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          item.label(ar),
                          style: TextStyle(
                            color: foreground,
                            fontWeight: FontWeight.w700,
                            fontSize: 13.sp,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '+${item.price}',
                          style: TextStyle(
                            color: active ? Colors.white70 : palette.link,
                            fontWeight: FontWeight.w800,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
