import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/models/home_product.dart';
import '../../product_details/widgets/product_quantity.dart';
import '../cart_controller.dart';

class CartItemTile extends StatelessWidget {
  final HomeProduct product;
  final CartLine line;

  const CartItemTile({
    super.key,
    required this.product,
    required this.line,
  });

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;
    final palette = context.palette;
    final ar = context.l10n.isArabic;
    final options = [
      if (line.size != null) line.size!.label(ar),
      if (line.spice != null) line.spice!.label(ar),
      ...line.extras.map((e) => e.label(ar)),
    ];

    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(product.imagePath, width: 70.w, height: 70.w),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: AppTextStyles.fieldLabel(context)),
                    if (options.isNotEmpty) Text(options.join(' • ')),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => cart.delete(line.id),
                icon: Icon(SolarIconsOutline.trashBinMinimalistic, color: palette.error),
              ),
            ],
          ),
          if (line.notes.isNotEmpty) Text(line.notes),
          SizedBox(height: 14.h),
          Row(
            children: [
              ProductQuantity(
                quantity: line.quantity,
                onAdd: line.quantity < 99 ? () => cart.add(line.id) : null,
                onRemove: line.quantity > 1 ? () => cart.remove(line.id) : null,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: FittedBox(
                  alignment: AlignmentDirectional.centerEnd,
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${line.unitPrice(product) * line.quantity} ${context.l10n.currency}',
                    style: AppTextStyles.link(context).copyWith(fontSize: 20.sp),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
