import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';

class ProductQuantity extends StatelessWidget {
  final int quantity;
  final VoidCallback? onAdd;
  final VoidCallback? onRemove;

  const ProductQuantity({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  Widget _button(IconData icon, VoidCallback? onTap, Color color) {
    return InkResponse(
      onTap: onTap == null
          ? null
          : () {
              HapticFeedback.lightImpact();
              onTap();
            },
      child: Icon(icon, size: 30.w, color: onTap == null ? color.withValues(alpha: 0.3) : color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.w),
      decoration: BoxDecoration(
        color: palette.fieldFill,
        borderRadius: BorderRadius.circular(26.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _button(SolarIconsOutline.minusCircle, onRemove, palette.text),
          SizedBox(
            width: 38.w,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                '$quantity',
                key: ValueKey(quantity),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w900,
                  color: palette.text,
                ),
              ),
            ),
          ),
          _button(SolarIconsBold.addCircle, onAdd, palette.primary),
        ],
      ),
    );
  }
}
