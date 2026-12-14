import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/home_category.dart';
import 'home_wheel_smile_painter.dart';

class HomeWheelItem extends StatelessWidget {
  final HomeCategory category;
  final double distance;
  final double verticalOffset;
  final VoidCallback onTap;

  const HomeWheelItem({
    super.key,
    required this.category,
    required this.distance,
    required this.verticalOffset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final focus = (1 - distance).clamp(0.0, 1.0);
    final isSelected = distance < 0.5;
    final diameter = lerpDouble(58.w, 72.w, focus)!;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Transform.translate(
          offset: Offset(0, verticalOffset),
          child: Column(
            children: [
              SizedBox(
                height: 76.w,
                child: Center(
                  child: Container(
                    width: diameter,
                    height: diameter,
                    padding: EdgeInsets.all(9.w),
                    decoration: BoxDecoration(
                      color: palette.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: palette.primary.withValues(
                            alpha: 0.06 + 0.14 * focus,
                          ),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Image.asset(category.imagePath, fit: BoxFit.contain),
                  ),
                ),
              ),
              SizedBox(height: 4.w),
              Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body(context).copyWith(
                  fontSize: 12.sp,
                  height: 1.4,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? palette.text : palette.textSecondary,
                ),
              ),
              SizedBox(height: 4.w),
              Opacity(
                opacity: focus,
                child: CustomPaint(
                  size: Size(24.w, 8.w),
                  painter: HomeWheelSmilePainter(color: palette.link),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
