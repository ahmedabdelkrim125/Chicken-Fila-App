import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/home_category.dart';

class HomeCategoryItem extends StatelessWidget {
  final HomeCategory category;
  final bool isSelected;
  final double scale;
  final double opacity;
  final VoidCallback onTap;

  const HomeCategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.scale,
    required this.opacity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            width: 74.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 60.w,
                  height: 60.w,
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? palette.primary.withValues(alpha: 0.12)
                        : palette.surface,
                    border: Border.all(
                      color: isSelected ? palette.primary : palette.border,
                      width: isSelected ? 2.2 : 1.2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: palette.primary.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: ClipOval(
                    child: Image.asset(category.imagePath, fit: BoxFit.contain),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(context).copyWith(
                    fontSize: 12.sp,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? palette.link : palette.text,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
