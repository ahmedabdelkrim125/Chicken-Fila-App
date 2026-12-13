import 'package:flutter/material.dart';
import '../../features/auth/forgot_password/forgot_password_page.dart';
import '../../features/auth/login/login_page.dart';
import '../../features/auth/signup/signup_page.dart';
import '../../features/main/main_shell_page.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/splash/splash_page.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return _fade(const OnboardingPage(), settings, 400);
      case AppRoutes.login:
        return _fade(const LoginPage(), settings, 500);
      case AppRoutes.signup:
        return _slideFade(const SignupPage(), settings);
      case AppRoutes.forgotPassword:
        return _slideFade(const ForgotPasswordPage(), settings);
      case AppRoutes.main:
        return _fade(const MainShellPage(), settings, 450);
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

  static PageRoute<dynamic> _slideFade(Widget page, RouteSettings settings) {
    final curve = CurveTween(curve: Curves.easeOutCubic);
    final offset = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    );

    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation.drive(curve),
          child: SlideTransition(
            position: animation.drive(offset.chain(curve)),
            child: child,
          ),
        );
      },
    );
  }
}
