import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/utils/responsive_extension.dart';
import 'logo_layer.dart';

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  static const double _aspect = 0.88;
  static const int _bands = 12;
  static const double _stagger = 0.035;
  static const double _span = 0.5;

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = 270.w;
    final height = width * _aspect;
    final screenW = context.screenWidth;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final p = ((t - 0.85) / 0.15).clamp(0.0, 1.0);
        final punch = 1 + 0.04 * sin(pi * p);

        return Transform.scale(
          scale: punch,
          child: SizedBox(
            width: width,
            height: height,
            child: Stack(
              clipBehavior: Clip.none,
              children: List.generate(_bands, (i) {
                final start = i * _stagger;
                final raw = ((t - start) / _span).clamp(0.0, 1.0);
                final eased = Curves.easeOutExpo.transform(raw);
                final dx = (i.isEven ? -1 : 1) * (1 - eased) * screenW;
                final top = i / _bands;
                final bottom = i == _bands - 1 ? 1.0 : (i + 1) / _bands + 0.003;

                return Transform.translate(
                  offset: Offset(dx, 0),
                  child: LogoLayer(
                    width: width,
                    height: height,
                    top: top,
                    bottom: bottom,
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}
