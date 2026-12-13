import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive_extension.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final double? radius;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.outlined = false,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bg = backgroundColor ?? palette.primary;
    final fg = foregroundColor ?? (outlined ? palette.link : Colors.white);
    final borderRadius = BorderRadius.circular(radius ?? 16.r);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: 20.w), SizedBox(width: 8.w)],
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(label, key: ValueKey(label), style: AppTextStyles.button),
        ),
      ],
    );

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 56.h,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: fg,
                side: BorderSide(color: fg, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: borderRadius),
              ),
              child: content,
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: bg,
                foregroundColor: fg,
                disabledBackgroundColor: bg.withValues(alpha: 0.4),
                disabledForegroundColor: fg.withValues(alpha: 0.8),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: borderRadius),
              ),
              child: content,
            ),
    );
  }
}
