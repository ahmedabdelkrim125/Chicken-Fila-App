import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_button.dart';
import '../product_details_controller.dart';

enum AddedAction { cart, shopping }

class ProductAddedSheet extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductAddedSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;
    final product = controller.product;

    final options = [
      controller.size.label(ar),
      if (controller.spice != null) controller.spice!.label(ar),
      ...controller.selectedExtras.map((item) => item.label(ar)),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: .3, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
              builder: (_, value, child) => Transform.scale(
                scale: value,
                child: child,
              ),
              child: Icon(
                SolarIconsBold.checkCircle,
                color: palette.success,
                size: 64.w,
              ),
            ),
            SizedBox(height: 14.h),
            Text(
              ar ? 'اتضاف للسلة بنجاح' : 'Added to your cart',
              style: AppTextStyles.authTitle(context),
            ),
            SizedBox(height: 18.h),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(product.imagePath, width: 60.w),
              title: Text(
                '${controller.quantity} × ${product.name}',
                style: AppTextStyles.fieldLabel(context),
              ),
              subtitle: Text(
                options.join(' • '),
                style: AppTextStyles.body(context).copyWith(fontSize: 13.sp),
              ),
              trailing: Text(
                '${controller.total} ${context.l10n.currency}',
                style: AppTextStyles.link(context),
              ),
            ),
            SizedBox(height: 22.h),
            AppButton(
              label: ar ? 'عرض السلة' : 'View cart',
              onPressed: () => Navigator.pop(context, AddedAction.cart),
            ),
            SizedBox(height: 12.h),
            AppButton(
              label: ar ? 'كمّل تسوق' : 'Continue shopping',
              outlined: true,
              onPressed: () => Navigator.pop(context, AddedAction.shopping),
            ),
          ],
        ),
      ),
    );
  }
}
