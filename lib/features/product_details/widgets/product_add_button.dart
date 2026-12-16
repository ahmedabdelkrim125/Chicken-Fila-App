import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class ProductAddButton extends StatelessWidget {
  final bool busy;
  final VoidCallback onPressed;

  const ProductAddButton({
    super.key,
    required this.busy,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;
    final height = 58.w;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Align(
          child: GestureDetector(
            onTap: busy ? null : onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeInOutCubic,
              width: busy ? height : constraints.maxWidth,
              height: height,
              decoration: BoxDecoration(
                color: busy ? palette.success : palette.primary,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: busy
                    ? Icon(
                        SolarIconsBold.checkCircle,
                        key: const ValueKey('done'),
                        color: Colors.white,
                        size: 30.w,
                      )
                    : FittedBox(
                        key: const ValueKey('idle'),
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              SolarIconsOutline.cartLargeMinimalistic,
                              color: Colors.white,
                              size: 24.w,
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              ar ? 'أضف إلى السلة' : 'Add to cart',
                              style: AppTextStyles.button.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
