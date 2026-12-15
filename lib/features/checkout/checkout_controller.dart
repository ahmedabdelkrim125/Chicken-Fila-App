import 'package:flutter/material.dart';

import '../cart/cart_controller.dart';
import '../home/models/home_product.dart';

enum DeliveryMethod { delivery, pickup }

class CheckoutController extends ChangeNotifier {
  final name = TextEditingController();
  final phone = TextEditingController();
  final area = TextEditingController();
  final street = TextEditingController();
  final details = TextEditingController();

  final cart = CartController.instance;

  DeliveryMethod method = DeliveryMethod.delivery;
  int step = 0;
  bool submitting = false;

  bool get delivery => method == DeliveryMethod.delivery;

  int get lastStep => 3;

  int total(bool ar) {
    final products = {
      for (final p in localizedHomeProducts(ar)) p.id: p,
    };

    return cart.lines.fold<int>(0, (sum, line) {
      final product = products[line.productId];
      if (product == null) return sum;
      return sum + line.unitPrice(product) * line.quantity;
    });
  }

  void selectMethod(DeliveryMethod value) {
    method = value;
    notifyListeners();
  }

  void next() {
    if (step >= lastStep) return;
    step++;
    notifyListeners();
  }

  void back() {
    if (step == 0) return;
    step--;
    notifyListeners();
  }

  void goTo(int index) {
    if (index < 0 || index > lastStep) return;
    step = index;
    notifyListeners();
  }

  String? submitDemo() {
    if (submitting || cart.lines.isEmpty) return null;
    submitting = true;
    final id = 'DEMO-${DateTime.now().millisecondsSinceEpoch}';
    notifyListeners();
    return id;
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    area.dispose();
    street.dispose();
    details.dispose();
    super.dispose();
  }
}
