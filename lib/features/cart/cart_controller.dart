import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../home/models/home_product.dart';
import '../product_details/product_options.dart';

@immutable
class CartLine {
  final String id;
  final String productId;
  final int quantity;
  final ProductOption? size;
  final ProductOption? spice;
  final List<ProductOption> extras;
  final String notes;

  const CartLine({
    required this.id,
    required this.productId,
    required this.quantity,
    this.size,
    this.spice,
    this.extras = const [],
    this.notes = '',
  });

  int unitPrice(HomeProduct product) {
    return product.price +
        (size?.price ?? 0) +
        (spice?.price ?? 0) +
        extras.fold<int>(0, (sum, item) => sum + item.price);
  }

  CartLine withQuantity(int value) {
    return CartLine(
      id: id,
      productId: productId,
      quantity: value,
      size: size,
      spice: spice,
      extras: extras,
      notes: notes,
    );
  }
}

class CartController extends ChangeNotifier {
  CartController._();

  static final CartController instance = CartController._();

  final Map<String, CartLine> _lines = {};

  List<CartLine> get lines => List.unmodifiable(_lines.values);

  Map<String, int> get items => Map.unmodifiable({
    for (final line in _lines.values) line.id: line.quantity,
  });

  int get totalQuantity => _lines.values.fold<int>(
    0,
    (sum, line) => sum + line.quantity,
  );

  int quantityOf(String id) => _lines[id]?.quantity ?? 0;

  int productQuantity(String productId) {
    return _lines.values
        .where((line) => line.productId == productId)
        .fold<int>(0, (sum, line) => sum + line.quantity);
  }

  void add(String id) {
    final current = _lines[id];
    if (current == null) {
      _lines[id] = CartLine(
        id: id,
        productId: id,
        quantity: 1,
      );
    } else {
      _lines[id] = current.withQuantity(current.quantity + 1);
    }
    notifyListeners();
  }

  void addProduct({
    required HomeProduct product,
    required int quantity,
    ProductOption? size,
    ProductOption? spice,
    List<ProductOption> extras = const [],
    String notes = '',
  }) {
    if (quantity <= 0) return;

    final cleanNotes = notes.trim();
    final sortedExtras = List<ProductOption>.from(extras)
      ..sort((a, b) => a.id.compareTo(b.id));

    final defaultSpice = ProductOptions.spices(product).firstOrNull;
    final isDefault = (size == null || size.id == 'regular') &&
        (spice == null || spice.id == defaultSpice?.id) &&
        sortedExtras.isEmpty &&
        cleanNotes.isEmpty;

    final id = isDefault
        ? product.id
        : jsonEncode([
            product.id,
            size?.id,
            spice?.id,
            sortedExtras.map((e) => e.id).toList(),
            cleanNotes,
          ]);

    final current = _lines[id];

    _lines[id] = CartLine(
      id: id,
      productId: product.id,
      quantity: (current?.quantity ?? 0) + quantity,
      size: size,
      spice: spice,
      extras: List.unmodifiable(sortedExtras),
      notes: cleanNotes,
    );

    notifyListeners();
  }

  void remove(String id) {
    final current = _lines[id];
    if (current == null) return;

    if (current.quantity <= 1) {
      _lines.remove(id);
    } else {
      _lines[id] = current.withQuantity(current.quantity - 1);
    }
    notifyListeners();
  }

  void delete(String id) {
    if (_lines.remove(id) != null) notifyListeners();
  }

  void clear() {
    if (_lines.isEmpty) return;
    _lines.clear();
    notifyListeners();
  }
}
