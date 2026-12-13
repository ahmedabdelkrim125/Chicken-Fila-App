import 'dart:math';

import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/home_category.dart';
import 'home_category_item.dart';
import 'home_dial_arc_painter.dart';

class HomeCategoriesDial extends StatefulWidget {
  final List<HomeCategory> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategoryChanged;
  final VoidCallback? onArrowTap;

  const HomeCategoriesDial({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategoryChanged,
    this.onArrowTap,
  });

  @override
  State<HomeCategoriesDial> createState() => _HomeCategoriesDialState();
}

class _HomeCategoriesDialState extends State<HomeCategoriesDial>
    with SingleTickerProviderStateMixin {
  static const double _stepAngle = 0.52;
  static const double _verticalScale = 0.85;
  static const double _dragPixelsPerStep = 76;

  late final AnimationController _snapController;
  Animation<double>? _snapAnimation;
  late double _dialPosition;
  int _snapTargetIndex = 0;

  int get _count => widget.categories.length;

  @override
  void initState() {
    super.initState();
    _dialPosition = widget.selectedIndex.toDouble();
    _snapTargetIndex = widget.selectedIndex;
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    )
      ..addListener(() {
        final anim = _snapAnimation;
        if (anim != null) {
          setState(() => _dialPosition = anim.value);
        }
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _dialPosition = _snapTargetIndex.toDouble());
        }
      });
  }

  @override
  void didUpdateWidget(covariant HomeCategoriesDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex &&
        widget.selectedIndex != _nearestIndex(_dialPosition)) {
      _animateToTarget(widget.selectedIndex.toDouble());
    }
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  double _signedDelta(int index, double position) {
    var d = (index - position) % _count;
    if (d > _count / 2) d -= _count;
    if (d < -_count / 2) d += _count;
    return d;
  }

  int _nearestIndex(double position) {
    final rounded = position.round() % _count;
    return rounded < 0 ? rounded + _count : rounded;
  }

  void _animateToTarget(double targetPosition) {
    _snapController.stop();
    _snapTargetIndex = _nearestIndex(targetPosition);
    _snapAnimation = Tween<double>(
      begin: _dialPosition,
      end: targetPosition,
    ).animate(
      CurvedAnimation(parent: _snapController, curve: Curves.easeOutBack),
    );
    widget.onCategoryChanged(_snapTargetIndex);
    _snapController.forward(from: 0);
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _snapController.stop();
    setState(() {
      _dialPosition -= details.delta.dx / _dragPixelsPerStep;
    });
    final nearest = _nearestIndex(_dialPosition);
    if (nearest != widget.selectedIndex) {
      widget.onCategoryChanged(nearest);
    }
  }

  void _onDragEnd(DragEndDetails details) {
    final velocityDx = details.velocity.pixelsPerSecond.dx;
    final momentumSteps = (velocityDx / 900).clamp(-1.5, 1.5);
    final target = (_dialPosition - momentumSteps).roundToDouble();
    _animateToTarget(target);
  }

  void _spinToCategory(int index) {
    final delta = _signedDelta(index, _dialPosition);
    _animateToTarget(_dialPosition + delta);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final activeCategory = widget.categories[_nearestIndex(_dialPosition)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.categoriesTitle,
          style: AppTextStyles.fieldLabel(context).copyWith(fontSize: 15.sp),
        ),
        SizedBox(height: 10.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final arcRadius = ((width - 78.w) / (2 * sin(2 * _stepAngle)))
                .clamp(115.0, 195.0);
            final topCenterOffset = 30.w;
            final maxDy =
                (1 - cos(2 * _stepAngle)) * arcRadius * _verticalScale;
            final dialHeight = maxDy + 100.h;
            final itemWidth = 74.w;

            // Sort outer items first so the active center item stays on top.
            final orderedIndices = List<int>.generate(_count, (i) => i)
              ..sort((a, b) {
                final da = _signedDelta(a, _dialPosition).abs();
                final db = _signedDelta(b, _dialPosition).abs();
                return db.compareTo(da);
              });

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragUpdate: _onDragUpdate,
              onHorizontalDragEnd: _onDragEnd,
              child: SizedBox(
                width: width,
                height: dialHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: HomeDialArcPainter(
                          arcColor: palette.border,
                          activeDotColor: palette.primary,
                          arcRadius: arcRadius,
                          topOffset: topCenterOffset,
                          verticalScale: _verticalScale,
                        ),
                      ),
                    ),
                    for (final index in orderedIndices)
                      Builder(
                        builder: (context) {
                          final d = _signedDelta(index, _dialPosition);
                          final absD = d.abs();
                          if (absD > 2.35) return const SizedBox.shrink();

                          final theta = d * _stepAngle;
                          final dx = sin(theta) * arcRadius;
                          final dy =
                              (1 - cos(theta)) * arcRadius * _verticalScale;
                          final closeness = (1 - (absD / 2.2)).clamp(0.0, 1.0);
                          final scale = 0.72 + 0.28 * closeness;
                          final opacity =
                              (1 - (absD - 1.6).clamp(0.0, 0.75) / 0.75).clamp(
                                0.0,
                                1.0,
                              );

                          return Positioned(
                            left: (width / 2) + dx - (itemWidth / 2),
                            top: dy,
                            child: HomeCategoryItem(
                              category: widget.categories[index],
                              isSelected: absD < 0.45,
                              scale: scale,
                              opacity: opacity,
                              onTap: () => _spinToCategory(index),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        Center(
          child: Column(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Container(
                  key: ValueKey(activeCategory.id),
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: palette.primary.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Text(
                    '${l10n.selectedCategoryPrefix} ${activeCategory.name}',
                    style: AppTextStyles.body(context).copyWith(
                      color: palette.link,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              InkWell(
                customBorder: const CircleBorder(),
                onTap: widget.onArrowTap ??
                    () => _spinToCategory((widget.selectedIndex + 1) % _count),
                child: Padding(
                  padding: EdgeInsets.all(6.w),
                  child: Icon(
                    SolarIconsOutline.altArrowDown,
                    size: 18.w,
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
