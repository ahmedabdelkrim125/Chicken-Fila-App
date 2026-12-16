import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_options.dart';

class ProductSizePicker extends StatelessWidget {
  final List<ProductOption> options;
  final ProductOption selected;
  final ValueChanged<ProductOption> onChanged;

  const ProductSizePicker({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < options.length; i++)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(options[i]),
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  width: (56 + 9 * i).w,
                  height: (56 + 9 * i).w,
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: options[i] == selected
                        ? palette.primary
                        : palette.surface,
                    border: Border.all(
                      color: options[i] == selected
                          ? palette.primary
                          : palette.border,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: palette.primary.withValues(
                          alpha: options[i] == selected ? 0.32 : 0,
                        ),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      options[i].label(ar),
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: options[i] == selected
                            ? Colors.white
                            : palette.text,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  options[i].price == 0
                      ? (ar ? 'أساسي' : 'Base')
                      : '+${options[i].price} ${context.l10n.currency}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: options[i] == selected
                        ? palette.link
                        : palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
