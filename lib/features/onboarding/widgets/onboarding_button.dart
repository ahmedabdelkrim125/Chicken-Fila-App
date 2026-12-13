import 'package:flutter/material.dart';

import '../../../core/const/app_colors.dart';
import '../../../core/const/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class OnboardingButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OnboardingButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            label,
            key: ValueKey(label),
            style: AppTextStyles.button,
          ),
        ),
      ),
    );
  }
}