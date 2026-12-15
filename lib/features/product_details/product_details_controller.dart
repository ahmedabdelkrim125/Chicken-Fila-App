import 'package:flutter/material.dart';

import '../cart/cart_controller.dart';
import '../home/models/home_product.dart';
import 'product_options.dart';

class ProductDetailsController extends ChangeNotifier {
  final HomeProduct product;
  final notes = TextEditingController();
  final selectedExtras = <ProductOption>{};

  static final _favorites = <String>{};

  late final sizes = ProductOptions.sizes(product);
  late final spices = ProductOptions.spices(product);
  late final extras = ProductOptions.extras(product);

  late ProductOption size = sizes.first;
  late ProductOption? spice = spices.firstOrNull;

  int quantity = 1;
  bool busy = false;

  ProductDetailsController(this.product);

  bool get favorite => _favorites.contains(product.id);

  int get unitPrice => product.price +
      size.price +
      (spice?.price ?? 0) +
      selectedExtras.fold<int>(0, (sum, item) => sum + item.price);

  int get total => unitPrice * quantity;

  void selectSize(ProductOption value) {
    size = value;
    notifyListeners();
  }

  void selectSpice(ProductOption value) {
    spice = value;
    notifyListeners();
  }

  void toggleExtra(ProductOption value) {
    if (!selectedExtras.add(value)) selectedExtras.remove(value);
    notifyListeners();
  }

  void changeQuantity(int delta) {
    quantity = (quantity + delta).clamp(1, 99).toInt();
    notifyListeners();
  }

  void toggleFavorite() {
    if (!_favorites.add(product.id)) _favorites.remove(product.id);
    notifyListeners();
  }

  bool addToCart() {
    if (busy) return false;
    busy = true;
    notifyListeners();

    CartController.instance.addProduct(
      product: product,
      quantity: quantity,
      size: size,
      spice: spice,
      extras: selectedExtras.toList(),
      notes: notes.text.trim(),
    );

    return true;
  }

  void release() {
    busy = false;
    notifyListeners();
  }

  @override
  void dispose() {
    notes.dispose();
    super.dispose();
  }
}
