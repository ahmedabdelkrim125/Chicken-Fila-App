import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class HomeBannerButton extends StatelessWidget {
  final VoidCallback onPressed;

  const HomeBannerButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.yellow,
        foregroundColor: AppColors.text,
        minimumSize: Size(116.w, 32.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.ltr,
        children: [
          Icon(SolarIconsOutline.arrowLeft, size: 18.w),
          SizedBox(width: 4.w),
          Text(
            context.l10n.orderNow,
            style: AppTextStyles.button.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
