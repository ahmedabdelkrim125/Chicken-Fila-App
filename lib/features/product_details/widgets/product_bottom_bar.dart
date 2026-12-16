import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';
import 'product_add_button.dart';
import 'product_quantity.dart';
import 'product_rolling_price.dart';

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

    return SafeArea(
      top: false,
      minimum: EdgeInsets.fromLTRB(14.w, 0, 14.w, 12.h),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(32.r),
          border: Border.all(color: palette.border),
          boxShadow: [
            BoxShadow(
              color: palette.primary.withValues(alpha: 0.18),
              blurRadius: 26,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.total,
                        style: AppTextStyles.body(context),
                      ),
                      ProductRollingPrice(
                        value: controller.total,
                        currency: context.l10n.currency,
                        style: AppTextStyles.link(context).copyWith(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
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
            SizedBox(height: 12.h),
            ProductAddButton(busy: controller.busy, onPressed: onAdd),
          ],
        ),
      ),
    );
  }
}
