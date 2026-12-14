import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/home_category.dart';
import 'home_wheel_band_painter.dart';
import 'home_wheel_item.dart';

class HomeCategoriesWheel extends StatefulWidget {
  final List<HomeCategory> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategoryChanged;

  const HomeCategoriesWheel({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategoryChanged,
  });

  @override
  State<HomeCategoriesWheel> createState() => _HomeCategoriesWheelState();
}

class _HomeCategoriesWheelState extends State<HomeCategoriesWheel> {
  static const double _viewportFraction = 0.22;
  static const double _maxDistance = 2.5;
  static const int _loops = 1000;

  late final PageController _controller;
  late final int _initialPage;
  late int _reportedIndex;

  int get _count => widget.categories.length;

  double get _page {
    if (_controller.hasClients && _controller.position.haveDimensions) {
      return _controller.page ?? _initialPage.toDouble();
    }
    return _initialPage.toDouble();
  }

  @override
  void initState() {
    super.initState();
    _reportedIndex = widget.selectedIndex;
    _initialPage = _count * _loops + widget.selectedIndex;
    _controller = PageController(
      initialPage: _initialPage,
      viewportFraction: _viewportFraction,
    );
  }

  @override
  void didUpdateWidget(covariant HomeCategoriesWheel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex == oldWidget.selectedIndex ||
        widget.selectedIndex == _reportedIndex) {
      return;
    }
    _reportedIndex = widget.selectedIndex;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.hasClients) return;
      final current = _page.round();
      var step = (widget.selectedIndex - current) % _count;
      if (step > _count / 2) step -= _count;
      _animateTo(current + step);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateTo(int page) {
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  void _handlePageChanged(int page) {
    final index = page % _count;
    _reportedIndex = index;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onCategoryChanged(index);
      });
      return;
    }
    HapticFeedback.selectionClick();
    widget.onCategoryChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    if (_count == 0) return const SizedBox.shrink();

    final palette = context.palette;
    final curve = 7.w;
    final labelHeight = MediaQuery.textScalerOf(context).scale(12.sp) * 1.6;
    final height = 96.w + labelHeight + curve * _maxDistance * _maxDistance;

    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return CustomPaint(
            painter: HomeWheelBandPainter(
              color: palette.primary.withValues(alpha: 0.08),
              itemWidth: constraints.maxWidth * _viewportFraction,
              centerY: 38.w,
              curve: curve,
              thickness: 48.w,
            ),
            child: PageView.builder(
              controller: _controller,
              onPageChanged: _handlePageChanged,
              itemBuilder: (context, page) {
                return AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final distance = (page - _page).abs().clamp(
                      0.0,
                      _maxDistance,
                    );
                    return HomeWheelItem(
                      category: widget.categories[page % _count],
                      distance: distance,
                      verticalOffset: distance * distance * curve,
                      onTap: () => _animateTo(page),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
