import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/home_product.dart';

class HomeProductMeta extends StatelessWidget {
  final HomeProduct product;
  final Color color;

  const HomeProductMeta({
    super.key,
    required this.product,
    required this.color,
  });

  Widget _entry(BuildContext context, IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14.w, color: context.palette.accent),
        SizedBox(width: 3.w),
        Text(
          label,
          style: AppTextStyles.body(
            context,
          ).copyWith(fontSize: 11.sp, color: color),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Wrap(
      spacing: 8.w,
      runSpacing: 4.h,
      children: [
        _entry(context, Icons.star_rounded, '${product.rating}'),
        _entry(context, Icons.schedule, '${product.minutes} ${l10n.minutes}'),
        _entry(
          context,
          Icons.local_fire_department,
          '${product.calories} ${l10n.calories}',
        ),
      ],
    );
  }
}
