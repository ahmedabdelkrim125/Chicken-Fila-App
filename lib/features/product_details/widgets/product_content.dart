import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/widgets/home_product_meta.dart';
import '../product_details_controller.dart';
import 'product_extras.dart';
import 'product_reveal.dart';
import 'product_size_picker.dart';
import 'product_spice_meter.dart';

class ProductContent extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductContent({super.key, required this.controller});

  Widget _title(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        children: [
          Container(
            width: 5.w,
            height: 20.w,
            decoration: BoxDecoration(
              color: context.palette.accent,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            text,
            style: AppTextStyles.fieldLabel(context).copyWith(fontSize: 17.sp),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final product = controller.product;
    final palette = context.palette;
    var index = 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22.w, 28.h, 22.w, 170.h),
      decoration: BoxDecoration(
        color: palette.scaffoldBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(36.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductReveal(
            index: index++,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: AppTextStyles.authTitle(
                          context,
                        ).copyWith(fontSize: 27.sp),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        product.description,
                        style: AppTextStyles.body(context),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Transform.rotate(
                  angle: -0.06,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Text(
                      '${product.price} ${context.l10n.currency}',
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          ProductReveal(
            index: index++,
            child: HomeProductMeta(product: product, color: palette.textSecondary),
          ),
          if (controller.sizes.length > 1) ...[
            SizedBox(height: 28.h),
            ProductReveal(
              index: index++,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(context, ar ? 'اختار الحجم' : 'Pick your size'),
                  ProductSizePicker(
                    options: controller.sizes,
                    selected: controller.size,
                    onChanged: controller.selectSize,
                  ),
                ],
              ),
            ),
          ],
          if (controller.spices.isNotEmpty) ...[
            SizedBox(height: 30.h),
            ProductReveal(
              index: index++,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(context, ar ? 'قد إيه حراق؟' : 'How hot?'),
                  ProductSpiceMeter(
                    options: controller.spices,
                    selected: controller.spice,
                    onChanged: controller.selectSpice,
                  ),
                ],
              ),
            ),
          ],
          if (controller.extras.isNotEmpty) ...[
            SizedBox(height: 30.h),
            ProductReveal(
              index: index++,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(context, ar ? 'إضافات على مزاجك' : 'Make it yours'),
                  ProductExtras(controller: controller),
                ],
              ),
            ),
          ],
          SizedBox(height: 30.h),
          ProductReveal(
            index: index++,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _title(context, ar ? 'ملاحظات الطلب' : 'Order notes'),
                TextField(
                  controller: controller.notes,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 250,
                  decoration: InputDecoration(
                    hintText: ar ? 'مثلاً: من غير مايونيز' : 'No mayonnaise',
                    filled: true,
                    fillColor: palette.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide(color: palette.border),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
