import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'product_hero_painter.dart';

class ProductHero extends StatefulWidget {
  final String imagePath;
  final Animation<double> route;
  final double sizeScale;
  final int embers;
  final double height;

  const ProductHero({
    super.key,
    required this.imagePath,
    required this.route,
    required this.sizeScale,
    required this.embers,
    required this.height,
  });

  @override
  State<ProductHero> createState() => _ProductHeroState();
}

class _ProductHeroState extends State<ProductHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: ProductHeroPainter(
                time: _time,
                ringColor: Colors.white,
                accent: AppColors.yellow,
                embers: widget.embers,
              ),
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.12),
            child: AnimatedBuilder(
              animation: Listenable.merge([_time, widget.route]),
              child: SizedBox(
                height: widget.height * 0.56,
                child: AnimatedScale(
                  scale: widget.sizeScale,
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.elasticOut,
                  child: Image.asset(widget.imagePath, fit: BoxFit.contain),
                ),
              ),
              builder: (context, child) {
                final r = Curves.easeOutCubic.transform(widget.route.value);
                final arc = math.sin(math.pi * r);
                final wave = math.sin(_time.value * math.pi * 2);
                return Transform.translate(
                  offset: Offset(32 * arc, 110 * (1 - r) - 30 * arc + wave * 7),
                  child: Transform.rotate(
                    angle: -0.22 * arc + wave * 0.03,
                    child: Transform.scale(
                      scale: 0.45 + 0.55 * r + 0.08 * arc,
                      child: child,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
