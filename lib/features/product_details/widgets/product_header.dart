import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../product_details_controller.dart';
import 'product_header_image.dart';

class ProductHeader extends StatelessWidget {
  final ProductDetailsController controller;
  final Animation<double> animation;

  const ProductHeader({
    super.key,
    required this.controller,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ar = context.l10n.isArabic;
    final height = math.min(MediaQuery.sizeOf(context).height * .32, 300.0);

    return SliverAppBar(
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      expandedHeight: math.max(height, 110.0),
      backgroundColor: palette.primary,
      foregroundColor: Colors.white,
      leading: IconButton(
        onPressed: () => Navigator.maybePop(context),
        icon: Icon(
          ar ? SolarIconsOutline.arrowRight : SolarIconsOutline.arrowLeft,
        ),
      ),
      actions: [
        ListenableBuilder(
          listenable: controller,
          builder: (_, _) => IconButton(
            onPressed: controller.toggleFavorite,
            icon: AnimatedScale(
              scale: controller.favorite ? 1.15 : 1,
              duration: const Duration(milliseconds: 220),
              child: Icon(
                controller.favorite
                    ? SolarIconsBold.heart
                    : SolarIconsOutline.heart,
                color: controller.favorite ? palette.accent : Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(width: 6.w),
      ],
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final top = MediaQuery.paddingOf(context).top;
          final collapsed = constraints.maxHeight <= top + 78;

          return FlexibleSpaceBar(
            centerTitle: true,
            titlePadding: const EdgeInsets.only(bottom: 15),
            title: AnimatedOpacity(
              opacity: collapsed ? 1 : 0,
              duration: const Duration(milliseconds: 160),
              child: Text(
                controller.product.name,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            background: ProductHeaderImage(
              imagePath: controller.product.imagePath,
              animation: animation,
            ),
          );
        },
      ),
    );
  }
}
