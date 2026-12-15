import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_extension.dart';
import '../home/models/home_product.dart';
import 'cart_controller.dart';
import 'widgets/cart_item_tile.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: Icon(
            context.l10n.isArabic
                ? SolarIconsOutline.arrowRight
                : SolarIconsOutline.arrowLeft,
          ),
        ),
      ),
      body: const CartPage(standalone: true),
    );
  }
}

class CartPage extends StatelessWidget {
  final bool standalone;

  const CartPage({super.key, this.standalone = false});

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;
    final l10n = context.l10n;
    final products = {
      for (final p in localizedHomeProducts(l10n.isArabic)) p.id: p,
    };

    return SafeArea(
      child: AdaptiveContentWrapper(
        child: ListenableBuilder(
          listenable: cart,
          builder: (_, _) {
            final lines = cart.lines;
            final valid = lines.every((line) => products.containsKey(line.productId));
            final total = lines.fold<int>(0, (sum, line) {
              final product = products[line.productId];
              return product == null
                  ? sum
                  : sum + line.unitPrice(product) * line.quantity;
            });

            return ListView(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, standalone ? 30.h : 145.h),
              children: [
                Text(l10n.navCart, style: AppTextStyles.authTitle(context)),
                SizedBox(height: 24.h),
                if (lines.isEmpty) Text(l10n.emptyCart),
                for (final line in lines)
                  if (products.containsKey(line.productId))
                    CartItemTile(
                      key: ValueKey(line.id),
                      product: products[line.productId]!,
                      line: line,
                    ),
                if (!valid)
                  Text(l10n.isArabic ? 'يوجد منتج غير متاح' : 'Item unavailable'),
                if (lines.isNotEmpty) ...[
                  SizedBox(height: 18.h),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.total),
                    trailing: Text(
                      '$total ${l10n.currency}',
                      style: AppTextStyles.link(context).copyWith(fontSize: 23.sp),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    height: 56,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: context.palette.primary,
                      ),
                      onPressed: valid
                          ? () => Navigator.pushNamed(context, AppRoutes.checkout)
                          : null,
                      child: Text(l10n.isArabic ? 'استكمال الطلب' : 'Checkout'),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
