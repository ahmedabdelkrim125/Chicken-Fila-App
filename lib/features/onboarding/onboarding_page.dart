import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_extension.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_preferences_bar.dart';
import 'data/onboarding_items.dart';
import 'widgets/onboarding_dots.dart';
import 'widgets/onboarding_slide.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late final AnimationController _transition;
  late final AnimationController _progress;

  int _index = 0;
  int? _from;
  double _dirX = 1;

  int get _last => onboardingImages.length - 1;

  @override
  void initState() {
    super.initState();
    _transition =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1100),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            setState(() => _from = null);
            _progress.forward(from: 0);
          }
        });

    _progress =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 5000),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed && _index < _last) {
            _go(_index + 1);
          }
        });

    _transition.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final path in onboardingImages) {
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  void dispose() {
    _transition.dispose();
    _progress.dispose();
    super.dispose();
  }

  void _go(int to) {
    if (to < 0 || to > _last || to == _index) return;
    if (_from != null) return;
    final forward = to > _index;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    _progress.stop();
    _progress.value = 0;
    setState(() {
      _from = _index;
      _index = to;
      _dirX = (forward ? 1 : -1) * (rtl ? -1 : 1);
    });
    _transition.forward(from: 0);
  }

  void _finish() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  void _onButton() {
    if (_index == _last) {
      _finish();
    } else {
      _go(_index + 1);
    }
  }

  void _onDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    if (velocity.abs() < 300) return;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final goNext = rtl ? velocity > 0 : velocity < 0;
    _go(goNext ? _index + 1 : _index - 1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = localizedOnboardingItems(l10n);
    final isLast = _index == _last;

    return Scaffold(
      backgroundColor: context.palette.scaffoldBackground,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragEnd: _onDragEnd,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 20.h),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppPreferencesBar(),
                    Visibility(
                      visible: !isLast,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: TextButton(
                        onPressed: _finish,
                        child: Text(
                          l10n.skip,
                          style: AppTextStyles.skip(context),
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: AnimatedBuilder(
                    animation: _transition,
                    builder: (context, _) {
                      final t = _transition.value;
                      final from = _from;
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          if (from != null)
                            OnboardingSlide(
                              item: items[from],
                              entering: false,
                              dirX: _dirX,
                              image:
                                  1 -
                                  const Interval(
                                    0,
                                    0.55,
                                    curve: Curves.easeInCubic,
                                  ).transform(t),
                              title:
                                  1 -
                                  const Interval(
                                    0.05,
                                    0.4,
                                    curve: Curves.easeInCubic,
                                  ).transform(t),
                              subtitle:
                                  1 -
                                  const Interval(
                                    0,
                                    0.35,
                                    curve: Curves.easeInCubic,
                                  ).transform(t),
                            ),
                          OnboardingSlide(
                            item: items[_index],
                            entering: true,
                            dirX: _dirX,
                            image: const Interval(
                              0.2,
                              0.95,
                              curve: Curves.easeOutCubic,
                            ).transform(t),
                            title: const Interval(
                              0.45,
                              0.9,
                              curve: Curves.easeOutCubic,
                            ).transform(t),
                            subtitle: const Interval(
                              0.55,
                              1,
                              curve: Curves.easeOutCubic,
                            ).transform(t),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 20.h),
                AnimatedBuilder(
                  animation: _progress,
                  builder: (context, _) => OnboardingDots(
                    count: items.length,
                    index: _index,
                    progress: _progress.value,
                  ),
                ),
                SizedBox(height: 22.h),
                AppButton(
                  label: isLast ? l10n.startNow : l10n.next,
                  onPressed: _onButton,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
