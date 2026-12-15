import 'package:flutter/foundation.dart';

class CartController extends ChangeNotifier {
  CartController._();

  static final CartController instance = CartController._();

  final Map<String, int> _items = {};

  Map<String, int> get items => Map.unmodifiable(_items);

  int quantityOf(String id) => _items[id] ?? 0;

  void add(String id) {
    _items[id] = quantityOf(id) + 1;
    notifyListeners();
  }

  void remove(String id) {
    final quantity = quantityOf(id);
    if (quantity == 0) return;
    if (quantity == 1) {
      _items.remove(id);
    } else {
      _items[id] = quantity - 1;
    }
    notifyListeners();
  }
}
