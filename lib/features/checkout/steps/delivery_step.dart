import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../checkout_controller.dart';

class DeliveryStep extends StatelessWidget {
  final CheckoutController controller;

  const DeliveryStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'تحب تستلم طلبك إزاي؟' : 'How would you like your order?',
          style: AppTextStyles.authTitle(context),
        ),
        SizedBox(height: 24.h),
        for (final method in DeliveryMethod.values)
          Builder(
            builder: (context) {
              final selected = controller.method == method;
              final delivery = method == DeliveryMethod.delivery;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: EdgeInsets.only(bottom: 16.h),
                decoration: BoxDecoration(
                  color: selected
                      ? palette.primary.withValues(alpha: .08)
                      : palette.surface,
                  borderRadius: BorderRadius.circular(22.r),
                  border: Border.all(
                    color: selected ? palette.primary : palette.border,
                    width: 1.5,
                  ),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(18.w),
                  onTap: () => controller.selectMethod(method),
                  leading: Icon(
                    delivery
                        ? SolarIconsOutline.home2
                        : SolarIconsOutline.cartLargeMinimalistic,
                    color: palette.primary,
                    size: 30.w,
                  ),
                  title: Text(
                    delivery
                        ? (ar ? 'توصيل للبيت' : 'Delivery')
                        : (ar ? 'استلام من الفرع' : 'Pickup'),
                    style: AppTextStyles.fieldLabel(context),
                  ),
                  subtitle: Text(
                    delivery
                        ? (ar ? 'هنحتاج عنوانك' : 'Address required')
                        : 'Chicken Fila City Stars',
                  ),
                  trailing: selected
                      ? Icon(SolarIconsBold.checkCircle, color: palette.primary)
                      : null,
                ),
              );
            },
          ),
      ],
    );
  }
}
