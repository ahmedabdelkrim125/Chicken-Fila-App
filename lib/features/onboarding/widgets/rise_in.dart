import 'package:flutter/material.dart';

class RiseIn extends StatelessWidget {
  final double progress;
  final Widget child;

  const RiseIn({super.key, required this.progress, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: FractionalTranslation(
        translation: Offset(0, 1 - progress),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: child,
        ),
      ),
    );
  }
}
