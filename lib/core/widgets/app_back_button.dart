import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../theme/app_colors.dart';
import '../utils/responsive_extension.dart';

class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final palette = context.palette;

    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed ?? () => Navigator.of(context).maybePop(),
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: palette.surface,
          border: Border.all(color: palette.border),
        ),
        child: Icon(
          rtl ? SolarIconsOutline.arrowRight : SolarIconsOutline.arrowLeft,
          size: 22.w,
          color: palette.text,
        ),
      ),
    );
  }
}
