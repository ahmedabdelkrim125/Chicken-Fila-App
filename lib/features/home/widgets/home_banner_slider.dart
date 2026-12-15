import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';
import '../../../core/utils/responsive_extension.dart';
import 'home_banner_button.dart';
import 'home_banner_clipper.dart';
import 'home_banner_dots.dart';

class HomeBannerSlider extends StatefulWidget {
  final ValueChanged<int> onOrder;

  const HomeBannerSlider({super.key, required this.onOrder});

  @override
  State<HomeBannerSlider> createState() => _HomeBannerSliderState();
}

class _HomeBannerSliderState extends State<HomeBannerSlider> {
  static const List<String> _banners = [
    AppImages.bannerAd1,
    AppImages.bannerAd2,
    AppImages.bannerAd3,
  ];
  static const double _aspectRatio = 2576 / 1104;
  static const int _initialPage = 3000;

  final PageController _controller = PageController(initialPage: _initialPage);
  Timer? _timer;
  int _page = _initialPage;

  @override
  void initState() {
    super.initState();
    _restartTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients) return;
      _controller.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              SizedBox(
                height: constraints.maxWidth / _aspectRatio,
                child: ClipPath(
                  clipper: HomeBannerClipper(radius: 22.r, depth: 16.w),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        controller: _controller,
                        onPageChanged: (page) {
                          _page = page;
                          _restartTimer();
                        },
                        itemBuilder: (context, page) => Image.asset(
                          _banners[page % _banners.length],
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: 16.w,
                        bottom: 10.w,
                        child: HomeBannerButton(
                          onPressed: () =>
                              widget.onOrder(_page % _banners.length),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              HomeBannerDots(
                controller: _controller,
                count: _banners.length,
                initialPage: _initialPage,
              ),
            ],
          );
        },
      ),
    );
  }
}
