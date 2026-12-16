import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../checkout_controller.dart';

class CheckoutMethodSwitch extends StatelessWidget {
  final CheckoutController controller;

  const CheckoutMethodSwitch({super.key, required this.controller});

  Widget _segment(BuildContext context, DeliveryMethod method) {
    final selected = controller.method == method;
    final delivery = method == DeliveryMethod.delivery;
    final ar = context.l10n.isArabic;
    final color = selected ? Colors.white : context.palette.text;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => controller.selectMethod(method),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                delivery
                    ? SolarIconsOutline.home2
                    : SolarIconsOutline.cartLargeMinimalistic,
                color: color,
                size: 22.w,
              ),
              SizedBox(width: 6.w),
              Text(
                delivery
                    ? (ar ? 'توصيل' : 'Delivery')
                    : (ar ? 'استلام' : 'Pickup'),
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 15.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      height: 58.w,
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: palette.border),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutBack,
            alignment: controller.delivery
                ? AlignmentDirectional.centerStart
                : AlignmentDirectional.centerEnd,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: palette.primary,
                  borderRadius: BorderRadius.circular(25.r),
                ),
              ),
            ),
          ),
          Row(
            children: [
              _segment(context, DeliveryMethod.delivery),
              _segment(context, DeliveryMethod.pickup),
            ],
          ),
        ],
      ),
    );
  }
}
