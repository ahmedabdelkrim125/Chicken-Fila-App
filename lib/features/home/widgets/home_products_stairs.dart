import 'package:flutter/material.dart';

import '../../../core/utils/responsive_extension.dart';
import '../models/home_product.dart';
import 'home_product_card.dart';

class HomeProductsStairs extends StatelessWidget {
  final List<HomeProduct> products;

  const HomeProductsStairs({super.key, required this.products});

  Widget _column(int side) {
    return Expanded(
      child: Column(
        children: [
          if (side == 1) SizedBox(height: 64.w),
          for (var i = side; i < products.length; i += 2)
            Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: HomeProductCard(
                product: products[i],
                highlighted: i % 3 == 0,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Padding(
        key: ValueKey(products.firstOrNull?.categoryId),
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _column(0),
            SizedBox(width: 14.w),
            _column(1),
          ],
        ),
      ),
    );
  }
}
