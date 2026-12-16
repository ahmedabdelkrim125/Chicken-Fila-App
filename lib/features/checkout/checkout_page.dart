import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/widgets/app_button.dart';
import '../../core/utils/responsive_extension.dart';
import 'checkout_controller.dart';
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

    if (controller.step == 0 && !controller.ensureComplete()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        formKey.currentState?.validate();
      });
      return;
    }

    if (controller.step < controller.lastStep) {
      controller.next();
      return;
    }

    final receipt = controller.submit(context.l10n.isArabic);
    if (receipt == null) return;

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.orderSuccess,
      arguments: receipt,
    );
  }

  Widget _step() {
    return switch (controller.step) {
      0 => DeliveryStep(controller: controller, formKey: formKey),
      1 => const PaymentStep(),
      _ => ReviewStep(controller: controller),
    };
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    controller.seedArea(context.l10n.locationPresets.first);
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
                    CheckoutProgress(
                      step: controller.step,
                      labels: ar
                          ? const ['المكان', 'الدفع', 'التأكيد']
                          : const ['Where', 'Pay', 'Confirm'],
                    ),
                    SizedBox(height: 28.h),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween(
                              begin: const Offset(0.08, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: SingleChildScrollView(
                          key: ValueKey(controller.step),
                          child: _step(),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    AppButton(
                      label: controller.step == controller.lastStep
                          ? (ar ? 'أكّد واطبع الفاتورة' : 'Confirm and print receipt')
                          : (ar ? 'متابعة' : 'Continue'),
                      onPressed: controller.submitting ? null : _next,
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
