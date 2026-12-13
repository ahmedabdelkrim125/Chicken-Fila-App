import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../l10n/app_localizations.dart';
import '../settings/app_settings_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive_extension.dart';

class AppPreferencesBar extends StatelessWidget {
  const AppPreferencesBar({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.maybeOf(context);
    if (settings == null) return const SizedBox.shrink();

    final palette = context.palette;
    final l10n = context.l10n;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Tooltip(
          message: l10n.languageTooltip,
          child: InkWell(
            borderRadius: BorderRadius.circular(22.r),
            onTap: settings.toggleLocale,
            child: Container(
              height: 38.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(color: palette.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    SolarIconsOutline.global,
                    size: 18.w,
                    color: palette.text,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    l10n.switchLanguageLabel,
                    style: AppTextStyles.fieldLabel(context).copyWith(
                      fontSize: 13.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Tooltip(
          message: l10n.themeTooltip,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => settings.toggleTheme(brightness),
            child: Container(
              width: 38.h,
              height: 38.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.surface,
                border: Border.all(color: palette.border),
              ),
              child: Icon(
                isDark ? SolarIconsOutline.sun2 : SolarIconsOutline.moon,
                size: 18.w,
                color: palette.text,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
