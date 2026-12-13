import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../home/home_page.dart';
import 'widgets/app_floating_nav_bar.dart';
import 'widgets/tab_placeholder_page.dart';

class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: context.palette.scaffoldBackground,
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: [
              HomePage(
                onCartTap: () => setState(() => _currentIndex = 1),
                onProfileTap: () => setState(() => _currentIndex = 3),
              ),
              TabPlaceholderPage(
                icon: SolarIconsOutline.cartLargeMinimalistic,
                title: l10n.navCart,
              ),
              TabPlaceholderPage(
                icon: SolarIconsOutline.billList,
                title: l10n.navOrders,
              ),
              TabPlaceholderPage(
                icon: SolarIconsOutline.userRounded,
                title: l10n.navProfile,
                showPreferences: true,
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AppFloatingNavBar(
              currentIndex: _currentIndex,
              onTabChange: (index) => setState(() => _currentIndex = index),
            ),
          ),
        ],
      ),
    );
  }
}
