import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/models/home_product.dart';
import '../checkout_controller.dart';

class ReviewStep extends StatelessWidget {
  final CheckoutController controller;

  const ReviewStep({super.key, required this.controller});

  Widget _summary(
    BuildContext context,
    IconData icon,
    String text,
    VoidCallback onEdit,
  ) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Icon(icon, size: 20.w, color: palette.primary),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(text, style: AppTextStyles.fieldLabel(context)),
          ),
          GestureDetector(
            onTap: onEdit,
            child: Text(
              ar ? 'تعديل' : 'Edit',
              style: TextStyle(
                color: palette.link,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;
    final currency = context.l10n.currency;
    final products = {for (final p in localizedHomeProducts(ar)) p.id: p};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'آخر نظرة قبل الطباعة' : 'One last look',
          style: AppTextStyles.authTitle(context),
        ),
        SizedBox(height: 18.h),
        Container(
          padding: EdgeInsets.all(18.w),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: palette.border),
          ),
          child: Column(
            children: [
              _summary(
                context,
                SolarIconsOutline.userRounded,
                '${controller.name.text.trim()} · ${controller.phone.text.trim()}',
                () => controller.goTo(0),
              ),
              _summary(
                context,
                controller.delivery
                    ? SolarIconsOutline.mapPoint
                    : SolarIconsOutline.cartLargeMinimalistic,
                controller.delivery
                    ? controller.addressSummary
                    : 'Chicken Fila City Stars',
                () => controller.goTo(0),
              ),
              _summary(
                context,
                SolarIconsOutline.billList,
                ar ? 'كاش عند الاستلام' : 'Cash on receipt',
                () => controller.goTo(1),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        for (final line in controller.cart.lines)
          if (products.containsKey(line.productId))
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Row(
                children: [
                  Container(
                    width: 34.w,
                    height: 34.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      '${line.quantity}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      products[line.productId]!.name,
                      style: AppTextStyles.fieldLabel(context),
                    ),
                  ),
                  Text(
                    '${line.unitPrice(products[line.productId]!) * line.quantity} $currency',
                    style: AppTextStyles.body(context),
                  ),
                ],
              ),
            ),
        Divider(color: palette.border, height: 28.h),
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.total,
                style: AppTextStyles.fieldLabel(context),
              ),
            ),
            Text(
              '${controller.total(ar)} $currency',
              style: AppTextStyles.link(context).copyWith(fontSize: 24.sp),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Text(
          ar
              ? 'طلب تجريبي، مش بيتبعت للمطعم. رسوم التوصيل لسه مش محددة.'
              : 'Demo order, not sent to the restaurant. Delivery fee not configured.',
          style: AppTextStyles.body(context).copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}
