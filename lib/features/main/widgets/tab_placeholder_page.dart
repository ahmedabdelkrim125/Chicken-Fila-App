import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_preferences_bar.dart';

class TabPlaceholderPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool showPreferences;

  const TabPlaceholderPage({
    super.key,
    required this.icon,
    required this.title,
    this.showPreferences = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 108.h),
        child: Column(
          children: [
            if (showPreferences)
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: AppPreferencesBar(),
              ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72.w,
                      height: 72.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: palette.primary.withValues(alpha: 0.1),
                      ),
                      child: Icon(icon, size: 32.w, color: palette.primary),
                    ),
                    SizedBox(height: 16.h),
                    Text(title, style: AppTextStyles.authTitle(context)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
