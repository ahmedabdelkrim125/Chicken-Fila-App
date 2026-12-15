import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class PaymentStep extends StatelessWidget {
  const PaymentStep({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'طريقة الدفع' : 'Payment method',
          style: AppTextStyles.authTitle(context),
        ),
        SizedBox(height: 24.h),
        Container(
          decoration: BoxDecoration(
            color: palette.primary.withValues(alpha: .06),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: palette.primary),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.all(18.w),
            leading: Icon(SolarIconsOutline.billList, color: palette.primary),
            title: Text(
              ar ? 'كاش عند الاستلام' : 'Cash on receipt',
              style: AppTextStyles.fieldLabel(context),
            ),
            subtitle: Text(
              ar ? 'الدفع عند استلام طلبك' : 'Pay when you receive your order',
            ),
            trailing: Icon(SolarIconsBold.checkCircle, color: palette.primary),
          ),
        ),
        SizedBox(height: 20.h),
        Text(
          ar ? 'الدفع الإلكتروني غير متاح حاليًا' : 'Online payment unavailable',
          style: AppTextStyles.body(context),
        ),
      ],
    );
  }
}
