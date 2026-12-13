import 'package:flutter/material.dart';

import '../../features/onboarding/onboarding_page.dart';
import '../../features/splash/splash_page.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return _fade(const OnboardingPage(), settings, 400);
      case AppRoutes.splash:
      default:
        return _fade(const SplashPage(), settings, 600);
    }
  }

  static PageRoute<dynamic> _fade(
    Widget page,
    RouteSettings settings,
    int milliseconds,
  ) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: Duration(milliseconds: milliseconds),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
