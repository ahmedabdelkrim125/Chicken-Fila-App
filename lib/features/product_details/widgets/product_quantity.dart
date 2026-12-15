import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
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

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      decoration: BoxDecoration(
        color: palette.fieldFill,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: palette.border),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onRemove,
              icon: const Icon(SolarIconsOutline.minusCircle),
              color: palette.primary,
            ),
            SizedBox(
              width: 28.w,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Text(
                  '$quantity',
                  key: ValueKey(quantity),
                  style: AppTextStyles.fieldLabel(context),
                ),
              ),
            ),
            IconButton(
              onPressed: onAdd,
              icon: const Icon(SolarIconsBold.addCircle),
              color: palette.primary,
            ),
          ],
        ),
      ),
    );
  }
}
