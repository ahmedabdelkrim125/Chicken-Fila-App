import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class CheckoutInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String summary;
  final bool editing;
  final String? hint;
  final VoidCallback? onToggle;
  final Widget child;

  const CheckoutInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.summary,
    required this.editing,
    this.hint,
    required this.onToggle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return AnimatedSize(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: palette.border),
          boxShadow: [
            BoxShadow(
              color: palette.primary.withValues(alpha: 0.07),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44.w,
                  height: 44.w,
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: palette.primary, size: 22.w),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.body(
                          context,
                        ).copyWith(fontSize: 12.sp),
                      ),
                      if (!editing)
                        Text(
                          summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.fieldLabel(
                            context,
                          ).copyWith(fontSize: 15.sp),
                        ),
                    ],
                  ),
                ),
                if (onToggle != null)
                  TextButton(
                    onPressed: onToggle,
                    child: Text(
                      editing ? (ar ? 'تم' : 'Done') : (ar ? 'تعديل' : 'Edit'),
                      style: TextStyle(
                        color: palette.link,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
              ],
            ),
            if (editing) ...[
              if (hint != null) ...[
                SizedBox(height: 10.h),
                Text(
                  hint!,
                  style: AppTextStyles.body(context).copyWith(fontSize: 12.sp),
                ),
              ],
              SizedBox(height: 16.h),
              child,
            ],
          ],
        ),
      ),
    );
  }
}
