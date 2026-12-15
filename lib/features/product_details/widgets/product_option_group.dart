import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_options.dart';

class ProductOptionGroup extends StatelessWidget {
  final String title;
  final List<ProductOption> options;
  final ProductOption? selected;
  final ValueChanged<ProductOption> onChanged;

  const ProductOptionGroup({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;
    final showPrice = options.any((item) => item.price > 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.fieldLabel(context)),
        SizedBox(height: 12.h),
        Row(
          children: [
            for (final item in options)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: InkWell(
                    onTap: () => onChanged(item),
                    borderRadius: BorderRadius.circular(18.r),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      padding: EdgeInsets.symmetric(vertical: 15.h),
                      decoration: BoxDecoration(
                        color: selected == item
                            ? palette.primary
                            : palette.fieldFill,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(
                          color: selected == item
                              ? palette.primary
                              : palette.border,
                        ),
                      ),
                      child: Column(
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              item.label(ar),
                              style: AppTextStyles.fieldLabel(context).copyWith(
                                color: selected == item
                                    ? Colors.white
                                    : palette.text,
                              ),
                            ),
                          ),
                          if (showPrice) ...[
                            SizedBox(height: 5.h),
                            Text(
                              item.price == 0
                                  ? (ar ? 'أساسي' : 'Included')
                                  : '+${item.price} ${context.l10n.currency}',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: selected == item
                                    ? Colors.white70
                                    : palette.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
