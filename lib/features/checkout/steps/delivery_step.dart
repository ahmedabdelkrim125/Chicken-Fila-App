import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../checkout_controller.dart';
import '../widgets/checkout_field.dart';
import '../widgets/checkout_info_card.dart';
import '../widgets/checkout_method_switch.dart';

class DeliveryStep extends StatelessWidget {
  final CheckoutController controller;
  final GlobalKey<FormState> formKey;

  const DeliveryStep({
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
            ar ? 'الفراخ جاية.. توصل فين؟' : 'Chicken incoming. Where to?',
            style: AppTextStyles.authTitle(context),
          ),
          SizedBox(height: 20.h),
          CheckoutMethodSwitch(controller: controller),
          SizedBox(height: 22.h),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: controller.delivery
                ? CheckoutInfoCard(
                    key: const ValueKey('address'),
                    icon: SolarIconsOutline.mapPoint,
                    title: ar ? 'عنوان التوصيل' : 'Delivery address',
                    summary: controller.addressSummary,
                    editing: controller.showAddressFields,
                    onToggle: controller.toggleAddress,
                    child: Column(
                      children: [
                        CheckoutField(
                          label: ar ? 'المدينة والمنطقة' : 'City and area',
                          controller: controller.area,
                        ),
                        CheckoutField(
                          label: ar
                              ? 'الشارع ورقم المبنى'
                              : 'Street and building',
                          controller: controller.street,
                        ),
                        CheckoutField(
                          label: ar
                              ? 'الدور والشقة وعلامة مميزة'
                              : 'Floor and apartment',
                          controller: controller.details,
                          optional: true,
                        ),
                      ],
                    ),
                  )
                : CheckoutInfoCard(
                    key: const ValueKey('branch'),
                    icon: SolarIconsOutline.cartLargeMinimalistic,
                    title: ar ? 'هتستلم من' : 'Pick up from',
                    summary: 'Chicken Fila City Stars',
                    editing: false,
                    onToggle: null,
                    child: const SizedBox.shrink(),
                  ),
          ),
          SizedBox(height: 14.h),
          CheckoutInfoCard(
            icon: SolarIconsOutline.userRounded,
            title: ar ? 'الطلب باسم' : 'Ordering as',
            summary: '${controller.name.text.trim()}  ·  ${controller.phone.text.trim()}',
            editing: controller.showWhoFields,
            hint: controller.showWhoFields && controller.firstTime
                ? (ar
                      ? 'بنسألك مرة واحدة بس، وبنحفظ بياناتك'
                      : 'We only ask once and save it for next time')
                : null,
            onToggle: controller.toggleWho,
            child: Column(
              children: [
                CheckoutField(
                  label: ar ? 'الاسم بالكامل' : 'Full name',
                  controller: controller.name,
                ),
                CheckoutField(
                  label: ar ? 'رقم الموبايل' : 'Mobile number',
                  controller: controller.phone,
                  phone: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
