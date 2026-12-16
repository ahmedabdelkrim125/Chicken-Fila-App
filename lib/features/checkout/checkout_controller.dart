import 'package:flutter/material.dart';

import '../../core/session/user_session.dart';
import '../cart/cart_controller.dart';
import '../home/models/delivery_location.dart';
import '../home/models/home_product.dart';
import 'models/order_receipt.dart';

enum DeliveryMethod { delivery, pickup }

class CheckoutController extends ChangeNotifier {
  static final RegExp _phoneRule = RegExp(r'^01[0125][0-9]{8}$');

  final name = TextEditingController();
  final phone = TextEditingController();
  final area = TextEditingController();
  final street = TextEditingController();
  final details = TextEditingController();

  final cart = CartController.instance;
  final session = UserSession.instance;

  DeliveryMethod method = DeliveryMethod.delivery;
  int step = 0;
  bool submitting = false;
  late bool editWho;
  late bool editAddress;
  late final bool firstTime;

  CheckoutController() {
    name.text = session.name;
    phone.text = session.phone;
    final saved = session.location;
    if (saved != null) {
      area.text = saved.cityArea;
      street.text = saved.street;
      details.text = saved.details;
    }
    editWho = !whoValid;
    firstTime = editWho;
    editAddress = !addressValid;
  }

  bool get delivery => method == DeliveryMethod.delivery;

  int get lastStep => 2;

  bool get whoValid =>
      name.text.trim().length >= 2 && _phoneRule.hasMatch(phone.text.trim());

  bool get addressValid =>
      area.text.trim().length >= 2 && street.text.trim().length >= 2;

  bool get showWhoFields => editWho;

  bool get showAddressFields => delivery && editAddress;

  String get addressSummary => [
    area.text.trim(),
    street.text.trim(),
    details.text.trim(),
  ].where((part) => part.isNotEmpty).join('، ');

  void seedArea(String fallback) {
    if (area.text.trim().isNotEmpty) return;
    area.text = fallback;
    editAddress = !addressValid;
  }

  void toggleWho() {
    editWho = !editWho;
    notifyListeners();
  }

  void toggleAddress() {
    editAddress = !editAddress;
    notifyListeners();
  }

  bool ensureComplete() {
    if (!whoValid) editWho = true;
    if (delivery && !addressValid) editAddress = true;
    notifyListeners();
    final complete = whoValid && (!delivery || addressValid);
    if (complete) saveProfile();
    return complete;
  }

  void saveProfile() {
    session.update(
      name: name.text.trim(),
      phone: phone.text.trim(),
      location: addressValid
          ? DeliveryLocation(
              cityArea: area.text.trim(),
              street: street.text.trim(),
              details: details.text.trim(),
            )
          : null,
    );
  }

  int total(bool ar) {
    final products = {for (final p in localizedHomeProducts(ar)) p.id: p};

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

  OrderReceipt? submit(bool ar) {
    if (submitting || cart.lines.isEmpty) return null;
    submitting = true;
    notifyListeners();

    session.update(
      name: name.text.trim(),
      phone: phone.text.trim(),
      location: addressValid
          ? DeliveryLocation(
              cityArea: area.text.trim(),
              street: street.text.trim(),
              details: details.text.trim(),
            )
          : null,
    );

    final products = {for (final p in localizedHomeProducts(ar)) p.id: p};
    final lines = <ReceiptLine>[
      for (final line in cart.lines)
        if (products.containsKey(line.productId))
          ReceiptLine(
            quantity: line.quantity,
            name: products[line.productId]!.name,
            options: [
              if (line.size != null) line.size!.label(ar),
              if (line.spice != null) line.spice!.label(ar),
              ...line.extras.map((extra) => extra.label(ar)),
            ].join(' • '),
            total: line.unitPrice(products[line.productId]!) * line.quantity,
          ),
    ];
    final amount = total(ar);
    final now = DateTime.now();
    final receipt = OrderReceipt(
      id: 'CF-${(now.millisecondsSinceEpoch % 100000).toString().padLeft(5, '0')}',
      createdAt: now,
      lines: lines,
      total: amount,
      customer: name.text.trim(),
      phone: phone.text.trim(),
      destination: delivery
          ? addressSummary
          : (ar ? 'استلام من الفرع' : 'Branch pickup'),
      payment: ar ? 'كاش عند الاستلام' : 'Cash on receipt',
    );
    cart.clear();
    return receipt;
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
