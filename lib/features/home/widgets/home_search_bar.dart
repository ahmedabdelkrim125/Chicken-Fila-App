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
          style: AppTextStyles.authTitle(context).copyWith(fontSize: 20.sp),
        ),
        SizedBox(height: 10.h),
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
                  fillColor: palette.fieldFill,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 14.h,
                  ),
                  prefixIcon: Icon(
                    SolarIconsOutline.minimalisticMagnifier,
                    size: 20.w,
                    color: palette.textSecondary,
                  ),
                  enabledBorder: _border(palette.border),
                  focusedBorder: _border(palette.primary, 1.5),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Tooltip(
              message: l10n.filterTooltip,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onFilterTap,
                child: Container(
                  width: 48.h,
                  height: 48.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.primary,
                  ),
                  child: Icon(
                    SolarIconsOutline.tuning_2,
                    size: 21.w,
                    color: Colors.white,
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
