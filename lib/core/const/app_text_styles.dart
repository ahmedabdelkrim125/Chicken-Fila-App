import 'package:flutter/material.dart';

import '../utils/responsive_extension.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String displayFont = 'IBMPlexSansArabic';
  static const String bodyFont = 'Tajawal';

  static const TextStyle location = TextStyle(
    fontFamily: bodyFont,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static TextStyle get onboardingTitle => TextStyle(
    fontFamily: displayFont,
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
    height: 1.35,
    color: AppColors.text,
  );

  static TextStyle get onboardingSubtitle => TextStyle(
    fontFamily: bodyFont,
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    height: 1.6,
    color: AppColors.textSecondary,
  );

  static TextStyle get button => TextStyle(
    fontFamily: bodyFont,
    fontSize: 17.sp,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static TextStyle get skip => TextStyle(
    fontFamily: bodyFont,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
  );
}
