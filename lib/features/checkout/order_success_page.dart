import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_extension.dart';

class OrderSuccessPage extends StatelessWidget {
  final String orderId;

  const OrderSuccessPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(28.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.elasticOut,
                  builder: (_, value, child) => Transform.scale(
                    scale: value,
                    child: child,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(32.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.success.withValues(alpha: .1),
                    ),
                    child: Icon(
                      SolarIconsBold.checkCircle,
                      color: AppColors.success,
                      size: 90.w,
                    ),
                  ),
                ),
                SizedBox(height: 32.h),
                Text(
                  ar ? 'اكتمل الطلب التجريبي' : 'Demo order completed',
                  style: AppTextStyles.authTitle(context),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 14.h),
                Text(orderId, style: AppTextStyles.link(context)),
                SizedBox(height: 16.h),
                Text(
                  ar
                      ? 'تمت تجربة خطوات الطلب بنجاح. لم يتم إرسال طلب حقيقي للمطعم أو خصم أي مبلغ.'
                      : 'The demo is complete. No order was sent or payment taken.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(context),
                ),
                SizedBox(height: 40.h),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: palette.primary),
                    onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.main,
                      (_) => false,
                    ),
                    child: Text(ar ? 'العودة للرئيسية' : 'Back to home'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
