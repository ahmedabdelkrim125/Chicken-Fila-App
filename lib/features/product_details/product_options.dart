import '../home/models/home_product.dart';

class ProductOption {
  final String id;
  final String ar;
  final String en;
  final int price;

  const ProductOption(this.id, this.ar, this.en, this.price);

  String label(bool isArabic) => isArabic ? ar : en;
}

class ProductOptions {
  ProductOptions._();

  static const regular = ProductOption(
    'regular', 'عادي', 'Regular', 0,
  );

  static const large = ProductOption(
    'large', 'كبير', 'Large', 25,
  );

  static const extraLarge = ProductOption(
    'extra_large', 'كبير جداً', 'Extra Large', 45,
  );

  static const mild = ProductOption(
    'mild', 'عادي', 'Original', 0,
  );

  static const spicy = ProductOption(
    'spicy', 'حار', 'Spicy', 0,
  );

  static const fire = ProductOption(
    'fire', 'حار جداً', 'Extra Hot', 0,
  );

  static const cheese = ProductOption(
    'cheese', 'جبنة شيدر', 'Cheddar Cheese', 15,
  );

  static const ranch = ProductOption(
    'ranch', 'صوص رانش', 'Ranch Sauce', 10,
  );

  static const garlic = ProductOption(
    'garlic', 'صوص توم', 'Garlic Sauce', 10,
  );

  static const fries = ProductOption(
    'fries', 'بطاطس إضافية', 'Extra Fries', 30,
  );

  static const drink = ProductOption(
    'drink', 'مشروب غازي', 'Soft Drink', 30,
  );

  static const chicken = ProductOption(
    'chicken', 'قطعة فراخ إضافية', 'Extra Chicken', 45,
  );

  static List<ProductOption> sizes(HomeProduct product) {
    switch (product.categoryId) {
      case 'drinks':
        return const [
          regular,
          ProductOption('large', 'كبير', 'Large', 10),
        ];
      case 'fries':
        return const [
          regular,
          ProductOption('large', 'كبير', 'Large', 15),
        ];
      case 'meals':
        return const [regular];
      default:
        return const [regular, large, extraLarge];
    }
  }

  static List<ProductOption> spices(HomeProduct product) {
    if (product.categoryId == 'drinks' ||
        product.categoryId == 'fries') {
      return const [];
    }
    if (product.id == 'crispy-Spicy Crispy' ||
        product.id == 'sandwiches-Zinger Sandwich') {
      return const [spicy, fire];
    }
    return const [mild, spicy, fire];
  }

  static List<ProductOption> extras(HomeProduct product) {
    switch (product.categoryId) {
      case 'drinks':
        return const [];
      case 'fries':
        return const [cheese, ranch, garlic];
      case 'crispy':
      case 'meals':
        return const [chicken, ranch, garlic, fries, drink];
      default:
        return const [cheese, ranch, garlic, fries, drink];
    }
  }
}
