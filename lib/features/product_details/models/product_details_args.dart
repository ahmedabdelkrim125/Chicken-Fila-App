import 'package:flutter/material.dart';

import '../../home/models/home_product.dart';

class ProductDetailsArgs {
  final HomeProduct product;
  final Rect origin;
  final bool reduceMotion;

  const ProductDetailsArgs({
    required this.product,
    required this.origin,
    this.reduceMotion = false,
  });
}
