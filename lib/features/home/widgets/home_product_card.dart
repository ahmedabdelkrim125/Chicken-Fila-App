import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../cart/widgets/cart_stepper.dart';
import '../models/home_product.dart';
import 'home_product_meta.dart';

class HomeProductCard extends StatelessWidget {
  final HomeProduct product;
  final bool highlighted;

  const HomeProductCard({
    super.key,
    required this.product,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final foreground = highlighted ? Colors.white : palette.text;
    final muted = highlighted ? Colors.white70 : palette.textSecondary;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: EdgeInsets.only(top: 48.w),
          padding: EdgeInsets.fromLTRB(12.w, 66.w, 12.w, 12.w),
          decoration: BoxDecoration(
            color: highlighted ? null : palette.surface,
            gradient: highlighted
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.primary, AppColors.primaryDark],
                  )
                : null,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(80.r),
              bottom: Radius.circular(24.r),
            ),
            boxShadow: [
              BoxShadow(
                color: palette.primary.withValues(alpha: 0.14),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.fieldLabel(
                  context,
                ).copyWith(fontSize: 16.sp, color: foreground),
              ),
              Text(
                product.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body(
                  context,
                ).copyWith(fontSize: 12.sp, height: 1.4, color: muted),
              ),
              SizedBox(height: 8.h),
              HomeProductMeta(product: product, color: muted),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        '${product.price} ${context.l10n.currency}',
                        style: AppTextStyles.link(context).copyWith(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w800,
                          color: highlighted ? palette.accent : palette.link,
                        ),
                      ),
                    ),
                  ),
                  CartStepper(
                    productId: product.id,
                    background: highlighted ? palette.accent : palette.primary,
                    foreground: highlighted
                        ? AppColors.primaryDark
                        : Colors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
        Image.asset(product.imagePath, width: 112.w, height: 112.w),
      ],
    );
  }
}
