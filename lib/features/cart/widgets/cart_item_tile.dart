import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/models/home_product.dart';
import 'cart_stepper.dart';

class CartItemTile extends StatelessWidget {
  final HomeProduct product;

  const CartItemTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: [
          Image.asset(product.imagePath, width: 64.w, height: 64.w),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: AppTextStyles.fieldLabel(context)),
                Text(
                  '${product.price} ${context.l10n.currency}',
                  style: AppTextStyles.link(context),
                ),
              ],
            ),
          ),
          CartStepper(
            productId: product.id,
            background: palette.primary,
            foreground: Colors.white,
          ),
        ],
      ),
    );
  }
}
