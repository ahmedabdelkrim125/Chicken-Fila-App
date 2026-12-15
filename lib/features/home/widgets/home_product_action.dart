import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class HomeProductAction extends StatelessWidget {
  final int price;
  final bool highlighted;
  final VoidCallback onTap;

  const HomeProductAction({
    super.key,
    required this.price,
    required this.highlighted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              '$price ${context.l10n.currency}',
              style: AppTextStyles.link(context).copyWith(
                fontSize: 17.sp,
                fontWeight: FontWeight.w900,
                color: highlighted ? palette.accent : palette.link,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Material(
          color: highlighted ? palette.accent : palette.primary,
          borderRadius: BorderRadius.circular(14.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(14.r),
            onTap: onTap,
            child: SizedBox.square(
              dimension: 42.w,
              child: Icon(
                SolarIconsOutline.cartLargeMinimalistic,
                size: 22.w,
                color: highlighted ? AppColors.primaryDark : Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
