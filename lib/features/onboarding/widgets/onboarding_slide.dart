import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../data/onboarding_items.dart';
import 'rise_in.dart';
import 'slide_image.dart';

class OnboardingSlide extends StatelessWidget {
  final OnboardingItem item;
  final double image;
  final double title;
  final double subtitle;
  final bool entering;
  final double dirX;

  const OnboardingSlide({
    super.key,
    required this.item,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.entering,
    required this.dirX,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: SlideImage(
              path: item.image,
              visibility: image,
              entering: entering,
              dirX: dirX,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        RiseIn(
          progress: title,
          child: Text(
            item.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.onboardingTitle(context),
          ),
        ),
        SizedBox(height: 8.h),
        RiseIn(
          progress: subtitle,
          child: Text(
            item.subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.onboardingSubtitle(context),
          ),
        ),
      ],
    );
  }
}
