import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../home/models/home_product.dart';
import '../checkout_controller.dart';

class ReviewStep extends StatelessWidget {
  final CheckoutController controller;

  const ReviewStep({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;
    final currency = context.l10n.currency;
    final products = {
      for (final p in localizedHomeProducts(ar)) p.id: p,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ar ? 'راجع طلبك' : 'Review your order',
          style: AppTextStyles.authTitle(context),
        ),
        SizedBox(height: 20.h),
        ListTile(
          title: Text(controller.name.text),
          subtitle: Text(controller.phone.text),
          trailing: TextButton(
            onPressed: () => controller.goTo(1),
            child: Text(ar ? 'تعديل' : 'Edit'),
          ),
        ),
        ListTile(
          title: Text(controller.delivery
              ? (ar ? 'توصيل' : 'Delivery')
              : (ar ? 'استلام من الفرع' : 'Pickup')),
          subtitle: Text(controller.delivery
              ? '${controller.area.text}، ${controller.street.text}، ${controller.details.text}'
              : 'Chicken Fila City Stars'),
          trailing: TextButton(
            onPressed: () => controller.goTo(0),
            child: Text(ar ? 'تعديل' : 'Edit'),
          ),
        ),
        ListTile(title: Text(ar ? 'كاش عند الاستلام' : 'Cash on receipt')),
        Divider(color: palette.border),
        for (final line in controller.cart.lines)
          if (products.containsKey(line.productId))
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${line.quantity} × ${products[line.productId]!.name}'),
              subtitle: Text([
                if (line.size != null) line.size!.label(ar),
                if (line.spice != null) line.spice!.label(ar),
                ...line.extras.map((e) => e.label(ar)),
                if (line.notes.isNotEmpty) line.notes,
              ].join(' • ')),
              trailing: Text(
                '${line.unitPrice(products[line.productId]!) * line.quantity} $currency',
              ),
            ),
        Divider(color: palette.border),
        ListTile(
          title: Text(context.l10n.total),
          trailing: Text(
            '${controller.total(ar)} $currency',
            style: AppTextStyles.link(context).copyWith(fontSize: 22.sp),
          ),
        ),
        Text(
          ar
              ? 'طلب تجريبي محلي، لا يتم إرساله للمطعم. رسوم التوصيل غير محددة.'
              : 'Local demo only. No order is sent. Delivery fees are not configured.',
          style: AppTextStyles.body(context),
        ),
      ],
    );
  }
}
