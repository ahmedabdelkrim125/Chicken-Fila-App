import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_options.dart';
import 'product_flame_painter.dart';

class ProductSpiceMeter extends StatelessWidget {
  final List<ProductOption> options;
  final ProductOption? selected;
  final ValueChanged<ProductOption> onChanged;

  const ProductSpiceMeter({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;
    final current = selected == null ? 0 : options.indexOf(selected!);

    return Row(
      children: [
        for (var i = 0; i < options.length; i++)
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                onChanged(options[i]);
              },
              child: Column(
                children: [
                  AnimatedScale(
                    scale: i == current ? 1.28 : 1,
                    duration: const Duration(milliseconds: 380),
                    curve: Curves.easeOutBack,
                    child: SizedBox(
                      width: 34.w,
                      height: 44.w,
                      child: CustomPaint(
                        painter: ProductFlamePainter(
                          lit: i <= current,
                          heat: options.length < 2 ? 1 : i / (options.length - 1),
                          idle: palette.textSecondary.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    options[i].label(ar),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: i == current
                          ? FontWeight.w800
                          : FontWeight.w500,
                      color: i == current ? palette.text : palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
