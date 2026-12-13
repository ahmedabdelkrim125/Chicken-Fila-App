import 'package:flutter/material.dart';

class FadeInUp extends StatelessWidget {
  final int index;
  final Widget child;

  const FadeInUp({super.key, required this.index, required this.child});

  static const int _baseMs = 500;
  static const int _stepMs = 90;

  @override
  Widget build(BuildContext context) {
    final delay = index * _stepMs;
    final total = _baseMs + delay;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 24),
            child: child,
          ),
        );
      },
    );
  }
}
