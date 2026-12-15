import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/widgets/home_product_meta.dart';
import '../product_details_controller.dart';
import 'product_extras.dart';
import 'product_option_group.dart';

class ProductContent extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final product = controller.product;
    final palette = context.palette;

    return Padding(
      padding: EdgeInsets.fromLTRB(22.w, 24.h, 22.w, 32.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.name, style: AppTextStyles.authTitle(context)),
          SizedBox(height: 6.h),
          Text(product.description, style: AppTextStyles.body(context)),
          SizedBox(height: 14.h),
          Text(
            '${product.price} ${context.l10n.currency}',
            style: AppTextStyles.link(context).copyWith(fontSize: 24.sp),
          ),
          SizedBox(height: 14.h),
          HomeProductMeta(product: product, color: palette.textSecondary),
          SizedBox(height: 24.h),
          Divider(color: palette.border),
          if (controller.sizes.length > 1) ...[
            SizedBox(height: 20.h),
            ProductOptionGroup(
              title: ar ? 'اختار الحجم' : 'Choose size',
              options: controller.sizes,
              selected: controller.size,
              onChanged: controller.selectSize,
            ),
          ],
          if (controller.spices.isNotEmpty) ...[
            SizedBox(height: 26.h),
            ProductOptionGroup(
              title: ar ? 'درجة الحراق' : 'Spice level',
              options: controller.spices,
              selected: controller.spice,
              onChanged: controller.selectSpice,
            ),
          ],
          if (controller.extras.isNotEmpty) ...[
            SizedBox(height: 26.h),
            ProductExtras(controller: controller),
          ],
          SizedBox(height: 22.h),
          Text(
            ar ? 'ملاحظات الطلب' : 'Order notes',
            style: AppTextStyles.fieldLabel(context),
          ),
          SizedBox(height: 12.h),
          TextField(
            controller: controller.notes,
            minLines: 3,
            maxLines: 5,
            maxLength: 250,
            decoration: InputDecoration(
              hintText: ar ? 'مثلاً: من غير مايونيز' : 'No mayonnaise',
              filled: true,
              fillColor: palette.fieldFill,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
