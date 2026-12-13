import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive_extension.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final bool isPassword;
  final bool enabled;
  final int? maxLength;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final TextDirection? textDirection;
  final TextDirection? hintTextDirection;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onSubmitted;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.isPassword = false,
    this.enabled = true,
    this.maxLength,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.textDirection,
    this.hintTextDirection,
    this.validator,
    this.onSubmitted,
    this.inputFormatters,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14.r),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final textAlign = widget.textDirection != null
        ? (isRtl ? TextAlign.right : TextAlign.left)
        : TextAlign.start;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppTextStyles.fieldLabel(context)),
        SizedBox(height: 8.h),
        TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          obscureText: _obscure,
          maxLength: widget.maxLength,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textDirection: widget.textDirection,
          textAlign: textAlign,
          validator: widget.validator,
          onFieldSubmitted: widget.onSubmitted,
          inputFormatters: widget.inputFormatters,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          cursorColor: palette.primary,
          style: AppTextStyles.fieldText(context),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintTextDirection: widget.hintTextDirection,
            hintStyle: AppTextStyles.fieldHint(context),
            counterText: '',
            filled: true,
            fillColor: palette.fieldFill,
            errorStyle: AppTextStyles.fieldError(context),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            prefixIcon: widget.icon == null
                ? null
                : Icon(widget.icon, size: 22.w),
            prefixIconColor: WidgetStateColor.resolveWith(
              (states) => states.contains(WidgetState.focused)
                  ? palette.primary
                  : palette.textSecondary,
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure
                          ? SolarIconsOutline.eyeClosed
                          : SolarIconsOutline.eye,
                      size: 22.w,
                      color: palette.textSecondary,
                    ),
                  )
                : null,
            enabledBorder: _border(palette.border),
            disabledBorder: _border(palette.border),
            focusedBorder: _border(palette.primary, 1.5),
            errorBorder: _border(palette.error),
            focusedErrorBorder: _border(palette.error, 1.5),
          ),
        ),
      ],
    );
  }
}
