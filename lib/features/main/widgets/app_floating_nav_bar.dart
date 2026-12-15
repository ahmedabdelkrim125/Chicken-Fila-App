import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';

class AppFloatingNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabChange;

  const AppFloatingNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;
    final activeColor = isDark ? Colors.white : palette.primary;
    final tabBgColor = isDark ? palette.scaffoldBackground : Colors.white;

    return SafeArea(
      top: false,
      child: AdaptiveContentWrapper(
        alignment: Alignment.bottomCenter,
        child: Container(
          margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 14.h),
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: palette.primary,
            borderRadius: BorderRadius.circular(40.r),
          ),
          child: GNav(
            selectedIndex: currentIndex,
            onTabChange: onTabChange,
            gap: 8.w,
            iconSize: 24.w,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            tabBorderRadius: 34.r,
            color: Colors.white.withValues(alpha: 0.85),
            activeColor: activeColor,
            tabBackgroundColor: tabBgColor,
            rippleColor: Colors.white.withValues(alpha: 0.12),
            hoverColor: Colors.white.withValues(alpha: 0.08),
            textStyle: TextStyle(
              fontFamily: AppTextStyles.bodyFont,
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: activeColor,
            ),
            tabs: [
              GButton(icon: SolarIconsOutline.home2, text: l10n.navHome),
              GButton(
                icon: SolarIconsOutline.cartLargeMinimalistic,
                text: l10n.navCart,
              ),
              GButton(icon: SolarIconsOutline.billList, text: l10n.navOrders),
              GButton(
                icon: SolarIconsOutline.userRounded,
                text: l10n.navProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
