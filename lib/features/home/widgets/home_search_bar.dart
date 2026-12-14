import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class HomeSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback onFilterTap;

  const HomeSearchBar({
    super.key,
    required this.controller,
    required this.onFilterTap,
    this.onChanged,
  });

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.homeSearchPrompt,
          style: AppTextStyles.authTitle(
            context,
          ).copyWith(color: Colors.white, fontSize: 25.sp),
        ),
        SizedBox(height: 14.h),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                cursorColor: palette.primary,
                style: AppTextStyles.fieldText(context),
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  hintStyle: AppTextStyles.fieldHint(context),
                  filled: true,
                  fillColor: palette.surface,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  prefixIcon: Icon(
                    SolarIconsOutline.minimalisticMagnifier,
                    size: 20.w,
                    color: palette.textSecondary,
                  ),
                  enabledBorder: _border(Colors.transparent),
                  focusedBorder: _border(palette.accent, 2),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Tooltip(
              message: l10n.filterTooltip,
              child: InkWell(
                borderRadius: BorderRadius.circular(16.r),
                onTap: onFilterTap,
                child: Container(
                  width: 52.w,
                  height: 52.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: palette.accent,
                  ),
                  child: Icon(
                    SolarIconsOutline.tuning_2,
                    size: 21.w,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
