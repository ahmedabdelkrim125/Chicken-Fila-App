import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';

class ProductExtras extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductExtras({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'إضافات على مزاجك' : 'Make it yours',
          style: AppTextStyles.fieldLabel(context),
        ),
        SizedBox(height: 12.h),
        for (final item in controller.extras)
          Builder(
            builder: (context) {
              final active = controller.selectedExtras.contains(item);

              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  color: active
                      ? palette.primary.withValues(alpha: .07)
                      : palette.fieldFill,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: active ? palette.primary : palette.border,
                  ),
                ),
                child: ListTile(
                  onTap: () => controller.toggleExtra(item),
                  leading: Icon(
                    active
                        ? SolarIconsBold.checkCircle
                        : SolarIconsOutline.addCircle,
                    color: palette.primary,
                  ),
                  title: Text(
                    item.label(ar),
                    style: AppTextStyles.fieldLabel(context),
                  ),
                  trailing: Text(
                    '+${item.price} ${context.l10n.currency}',
                    style: AppTextStyles.link(context),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
