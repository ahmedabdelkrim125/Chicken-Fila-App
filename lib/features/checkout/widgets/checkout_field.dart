import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class CheckoutField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool phone;
  final bool optional;

  const CheckoutField({
    super.key,
    required this.label,
    required this.controller,
    this.phone = false,
    this.optional = false,
  });

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;

    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),
      child: TextFormField(
        controller: controller,
        keyboardType: phone ? TextInputType.phone : TextInputType.text,
        textDirection: phone ? TextDirection.ltr : null,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: context.palette.fieldFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.r),
          ),
        ),
        validator: (value) {
          final text = value?.trim() ?? '';

          if (optional && text.isEmpty) return null;
          if (text.isEmpty) return ar ? 'الحقل مطلوب' : 'Required';

          if (phone && !RegExp(r'^01[0125][0-9]{8}$').hasMatch(text)) {
            return ar ? 'رقم الموبايل غير صحيح' : 'Invalid Egyptian number';
          }

          if (!phone && text.length < 2) {
            return ar ? 'أدخل بيانات صحيحة' : 'Enter valid information';
          }

          return null;
        },
      ),
    );
  }
}
