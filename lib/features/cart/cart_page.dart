import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_extension.dart';
import '../home/models/home_product.dart';
import 'cart_controller.dart';
import 'widgets/cart_item_tile.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;
    final l10n = context.l10n;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final products = localizedHomeProducts(isArabic);

    return SafeArea(
      bottom: false,
      child: AdaptiveContentWrapper(
        child: ListenableBuilder(
          listenable: cart,
          builder: (context, _) {
            final selected = products
                .where((product) => cart.quantityOf(product.id) > 0)
                .toList();
            final total = selected.fold<int>(
              0,
              (sum, product) =>
                  sum + product.price * cart.quantityOf(product.id),
            );
            return ListView(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 124.h),
              children: [
                Text(l10n.navCart, style: AppTextStyles.authTitle(context)),
                SizedBox(height: 16.h),
                if (selected.isEmpty)
                  Text(l10n.emptyCart, style: AppTextStyles.body(context)),
                for (final product in selected) CartItemTile(product: product),
                if (selected.isNotEmpty)
                  Text(
                    '${l10n.total}: $total ${l10n.currency}',
                    style: AppTextStyles.authTitle(
                      context,
                    ).copyWith(fontSize: 20.sp, color: context.palette.link),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
