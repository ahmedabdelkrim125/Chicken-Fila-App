import 'package:flutter/material.dart';
import '../../../core/const/app_images.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final double? logoWidth;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.logoWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppImages.logo,
          width: logoWidth ?? 140.w,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 20.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.authTitle(context),
        ),
        SizedBox(height: 8.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.authSubtitle(context),
        ),
      ],
    );
  }
}
