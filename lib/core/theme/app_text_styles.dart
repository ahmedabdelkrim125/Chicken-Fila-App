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

  static TextStyle onboardingTitle(BuildContext context) => TextStyle(
    fontFamily: displayFont,
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
    height: 1.35,
    color: context.palette.text,
  );

  static TextStyle onboardingSubtitle(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    height: 1.6,
    color: context.palette.textSecondary,
  );

  static TextStyle get button => TextStyle(
    fontFamily: bodyFont,
    fontSize: 17.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle skip(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    color: context.palette.textSecondary,
  );

  static TextStyle authTitle(BuildContext context) => TextStyle(
    fontFamily: displayFont,
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
    height: 1.35,
    color: context.palette.text,
  );

  static TextStyle authSubtitle(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    height: 1.6,
    color: context.palette.textSecondary,
  );

  static TextStyle fieldLabel(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: context.palette.text,
  );

  static TextStyle fieldText(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    color: context.palette.text,
  );

  static TextStyle fieldHint(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: context.palette.textSecondary.withValues(alpha: 0.7),
  );

  static TextStyle fieldError(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: context.palette.error,
  );

  static TextStyle body(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: context.palette.textSecondary,
  );

  static TextStyle link(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: context.palette.link,
  );

  static TextStyle loading(BuildContext context) => TextStyle(
    fontFamily: bodyFont,
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    color: context.palette.text,
  );

  static TextStyle get snack => TextStyle(
    fontFamily: bodyFont,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
}
