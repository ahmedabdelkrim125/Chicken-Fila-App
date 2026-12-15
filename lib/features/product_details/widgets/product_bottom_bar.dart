import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';
import 'product_quantity.dart';

class ProductBottomBar extends StatelessWidget {
  final ProductDetailsController controller;
  final VoidCallback onAdd;

  const ProductBottomBar({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return Material(
      color: palette.surface,
      elevation: 16,
      borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.total, style: AppTextStyles.body(context)),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 230),
                        child: Text(
                          '${controller.total} ${context.l10n.currency}',
                          key: ValueKey(controller.total),
                          style: AppTextStyles.link(context).copyWith(
                            fontSize: 23.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 14.w),
                ProductQuantity(
                  quantity: controller.quantity,
                  onAdd: controller.quantity < 99
                      ? () => controller.changeQuantity(1)
                      : null,
                  onRemove: controller.quantity > 1
                      ? () => controller.changeQuantity(-1)
                      : null,
                ),
              ],
            ),
            SizedBox(height: 14.h),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton.icon(
                onPressed: controller.busy ? null : onAdd,
                style: FilledButton.styleFrom(
                  backgroundColor: palette.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                ),
                icon: const Icon(SolarIconsOutline.cartLargeMinimalistic),
                label: Text(
                  ar ? 'أضف إلى السلة' : 'Add to cart',
                  style: AppTextStyles.button.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
