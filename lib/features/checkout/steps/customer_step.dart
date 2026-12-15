import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../checkout_controller.dart';
import '../widgets/checkout_field.dart';

class CustomerStep extends StatelessWidget {
  final CheckoutController controller;
  final GlobalKey<FormState> formKey;

  const CustomerStep({
    super.key,
    required this.controller,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ar ? 'بياناتك' : 'Your details',
            style: AppTextStyles.authTitle(context),
          ),
          SizedBox(height: 24.h),
          CheckoutField(
            label: ar ? 'الاسم بالكامل' : 'Full name',
            controller: controller.name,
          ),
          CheckoutField(
            label: ar ? 'رقم الموبايل' : 'Mobile number',
            controller: controller.phone,
            phone: true,
          ),
          if (controller.delivery) ...[
            SizedBox(height: 12.h),
            Text(
              ar ? 'عنوان التوصيل' : 'Delivery address',
              style: AppTextStyles.fieldLabel(context),
            ),
            SizedBox(height: 18.h),
            CheckoutField(
              label: ar ? 'المدينة والمنطقة' : 'City and area',
              controller: controller.area,
            ),
            CheckoutField(
              label: ar ? 'الشارع ورقم المبنى' : 'Street and building',
              controller: controller.street,
            ),
            CheckoutField(
              label: ar ? 'الدور والشقة وعلامة مميزة' : 'Floor and apartment',
              controller: controller.details,
              optional: true,
            ),
          ],
        ],
      ),
    );
  }
}
