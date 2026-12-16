import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';

class ProductTopBar extends StatelessWidget {
  final ProductDetailsController controller;

  const ProductTopBar({super.key, required this.controller});

  Widget _glass(IconData icon, VoidCallback onTap, {Color? color}) {
    return InkResponse(
      onTap: onTap,
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.18),
        ),
        child: Icon(icon, color: color ?? Colors.white, size: 22.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;
    final palette = context.palette;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _glass(
              ar ? SolarIconsOutline.arrowRight : SolarIconsOutline.arrowLeft,
              () => Navigator.maybePop(context),
            ),
            ListenableBuilder(
              listenable: controller,
              builder: (_, _) => AnimatedScale(
                scale: controller.favorite ? 1.2 : 1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: _glass(
                  controller.favorite
                      ? SolarIconsBold.heart
                      : SolarIconsOutline.heart,
                  controller.toggleFavorite,
                  color: controller.favorite ? palette.accent : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
