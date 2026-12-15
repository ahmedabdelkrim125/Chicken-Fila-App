import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFB71C1C);
  static const Color primaryDark = Color(0xFF7F0000);
  static const Color accent = Color(0xFFFFA000);
  static const Color yellow = Color(0xFFFFC107);
  static const Color background = Color(0xFFFFF8F1);
  static const Color text = Color(0xFF2B211D);
  static const Color textSecondary = Color(0xFF796A62);
  static const Color border = Color(0xFFE8DED7);
  static const Color fieldFill = Color(0xFFFAF7F5);
  static const Color success = Color(0xFF1E8E4E);
  static const Color error = Color(0xFFD32F2F);
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color primary;
  final Color link;
  final Color accent;
  final Color splashBackground;
  final Color scaffoldBackground;
  final Color surface;
  final Color text;
  final Color textSecondary;
  final Color border;
  final Color fieldFill;
  final Color success;
  final Color error;
  final Color snackErrorBackground;

  const AppPalette({
    required this.primary,
    required this.link,
    required this.accent,
    required this.splashBackground,
    required this.scaffoldBackground,
    required this.surface,
    required this.text,
    required this.textSecondary,
    required this.border,
    required this.fieldFill,
    required this.success,
    required this.error,
    required this.snackErrorBackground,
  });

  static const AppPalette light = AppPalette(
    primary: AppColors.primary,
    link: AppColors.primary,
    accent: AppColors.accent,
    splashBackground: AppColors.background,
    scaffoldBackground: Colors.white,
    surface: Colors.white,
    text: AppColors.text,
    textSecondary: AppColors.textSecondary,
    border: AppColors.border,
    fieldFill: AppColors.fieldFill,
    success: AppColors.success,
    error: AppColors.error,
    snackErrorBackground: AppColors.error,
  );

  static const AppPalette dark = AppPalette(
    primary: Color(0xFFD32F2F),
    link: Color(0xFFFF6B6B),
    accent: Color(0xFFFFB300),
    splashBackground: Color(0xFF181311),
    scaffoldBackground: Color(0xFF141110),
    surface: Color(0xFF1F1A18),
    text: Color(0xFFF7F1ED),
    textSecondary: Color(0xFFB5A8A1),
    border: Color(0xFF3A302C),
    fieldFill: Color(0xFF221C1A),
    success: Color(0xFF2E9E5B),
    error: Color(0xFFEF5350),
    snackErrorBackground: Color(0xFFC62828),
  );

  @override
  AppPalette copyWith({
    Color? primary,
    Color? link,
    Color? accent,
    Color? splashBackground,
    Color? scaffoldBackground,
    Color? surface,
    Color? text,
    Color? textSecondary,
    Color? border,
    Color? fieldFill,
    Color? success,
    Color? error,
    Color? snackErrorBackground,
  }) {
    return AppPalette(
      primary: primary ?? this.primary,
      link: link ?? this.link,
      accent: accent ?? this.accent,
      splashBackground: splashBackground ?? this.splashBackground,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      surface: surface ?? this.surface,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      fieldFill: fieldFill ?? this.fieldFill,
      success: success ?? this.success,
      error: error ?? this.error,
      snackErrorBackground: snackErrorBackground ?? this.snackErrorBackground,
    );
  }

  @override
  AppPalette lerp(covariant ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      primary: Color.lerp(primary, other.primary, t)!,
      link: Color.lerp(link, other.link, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      splashBackground: Color.lerp(
        splashBackground,
        other.splashBackground,
        t,
      )!,
      scaffoldBackground: Color.lerp(
        scaffoldBackground,
        other.scaffoldBackground,
        t,
      )!,
      surface: Color.lerp(surface, other.surface, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      fieldFill: Color.lerp(fieldFill, other.fieldFill, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      snackErrorBackground: Color.lerp(
        snackErrorBackground,
        other.snackErrorBackground,
        t,
      )!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette {
    final theme = Theme.of(this);
    return theme.extension<AppPalette>() ??
        (theme.brightness == Brightness.dark
            ? AppPalette.dark
            : AppPalette.light);
  }

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
