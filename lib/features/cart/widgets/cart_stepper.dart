import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/utils/responsive_extension.dart';
import '../cart_controller.dart';

class CartStepper extends StatelessWidget {
  final String productId;
  final Color background;
  final Color foreground;

  const CartStepper({
    super.key,
    required this.productId,
    required this.background,
    required this.foreground,
  });

  Widget _button(IconData icon, VoidCallback onTap) {
    return InkResponse(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: SizedBox(
        width: 34.w,
        height: 36.w,
        child: Icon(icon, size: 19.w, color: foreground),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;

    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        final quantity = cart.quantityOf(productId);
        return Material(
          color: background,
          borderRadius: BorderRadius.circular(20.r),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (quantity > 0) ...[
                  _button(Icons.remove, () => cart.remove(productId)),
                  Text(
                    '$quantity',
                    style: TextStyle(
                      color: foreground,
                      fontWeight: FontWeight.w800,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
                _button(Icons.add, () => cart.add(productId)),
              ],
            ),
          ),
        );
      },
    );
  }
}
