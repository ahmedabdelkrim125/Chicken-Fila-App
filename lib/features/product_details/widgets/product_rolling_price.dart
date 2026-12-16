import 'package:flutter/material.dart';

class ProductRollingPrice extends StatelessWidget {
  final int value;
  final String currency;
  final TextStyle style;

  const ProductRollingPrice({
    super.key,
    required this.value,
    required this.currency,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value.toDouble()),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (_, current, _) => Text('${current.round()} $currency', style: style),
    );
  }
}
