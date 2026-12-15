import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive_extension.dart';
import 'checkout_controller.dart';
import 'steps/customer_step.dart';
import 'steps/delivery_step.dart';
import 'steps/payment_step.dart';
import 'steps/review_step.dart';
import 'widgets/checkout_progress.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final controller = CheckoutController();
  final formKey = GlobalKey<FormState>();

  void _back() {
    if (controller.step == 0) {
      Navigator.pop(context);
    } else {
      controller.back();
    }
  }

  void _next() {
    FocusScope.of(context).unfocus();

    if (controller.step == 1 && formKey.currentState?.validate() != true) {
      return;
    }

    if (controller.step < controller.lastStep) {
      controller.next();
      return;
    }

    final id = controller.submitDemo();
    if (id == null) return;

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.orderSuccess,
      arguments: id,
    );
  }

  Widget _step() {
    return switch (controller.step) {
      0 => DeliveryStep(controller: controller),
      1 => CustomerStep(controller: controller, formKey: formKey),
      2 => const PaymentStep(),
      _ => ReviewStep(controller: controller),
    };
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;

    return ListenableBuilder(
      listenable: controller,
      builder: (_, _) => PopScope(
        canPop: controller.step == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.back();
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(ar ? 'إتمام الطلب' : 'Checkout'),
            leading: IconButton(
              onPressed: _back,
              icon: Icon(ar
                  ? SolarIconsOutline.arrowRight
                  : SolarIconsOutline.arrowLeft),
            ),
          ),
          body: SafeArea(
            child: AdaptiveContentWrapper(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    CheckoutProgress(step: controller.step),
                    SizedBox(height: 28.h),
                    Expanded(
                      child: SingleChildScrollView(
                        key: ValueKey(controller.step),
                        child: _step(),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: context.palette.primary,
                        ),
                        onPressed: controller.submitting ? null : _next,
                        child: Text(controller.step == controller.lastStep
                            ? (ar ? 'تأكيد الطلب التجريبي' : 'Confirm demo order')
                            : (ar ? 'متابعة' : 'Continue')),
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
