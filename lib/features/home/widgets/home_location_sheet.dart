import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../models/delivery_location.dart';

class HomeLocationSheet extends StatefulWidget {
  final DeliveryLocation initialLocation;

  const HomeLocationSheet({super.key, required this.initialLocation});

  static Future<DeliveryLocation?> show(
    BuildContext context, {
    required DeliveryLocation initialLocation,
  }) {
    return showModalBottomSheet<DeliveryLocation>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => HomeLocationSheet(initialLocation: initialLocation),
    );
  }

  @override
  State<HomeLocationSheet> createState() => _HomeLocationSheetState();
}

class _HomeLocationSheetState extends State<HomeLocationSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _cityController;
  late final TextEditingController _streetController;
  late final TextEditingController _detailsController;

  @override
  void initState() {
    super.initState();
    _cityController = TextEditingController(
      text: widget.initialLocation.cityArea,
    );
    _streetController = TextEditingController(
      text: widget.initialLocation.street,
    );
    _detailsController = TextEditingController(
      text: widget.initialLocation.details,
    );
  }

  @override
  void dispose() {
    _cityController.dispose();
    _streetController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      DeliveryLocation(
        cityArea: _cityController.text.trim(),
        street: _streetController.text.trim(),
        details: _detailsController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final presets = l10n.locationPresets;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: palette.border,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  l10n.chooseLocationTitle,
                  style: AppTextStyles.authTitle(
                    context,
                  ).copyWith(fontSize: 18.sp),
                ),
                SizedBox(height: 10.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: presets.map((preset) {
                    final selected = _cityController.text.trim() == preset;
                    return ChoiceChip(
                      label: Text(preset),
                      selected: selected,
                      showCheckmark: false,
                      selectedColor: palette.primary.withValues(alpha: 0.12),
                      backgroundColor: palette.fieldFill,
                      side: BorderSide(
                        color: selected ? palette.primary : palette.border,
                      ),
                      labelStyle: AppTextStyles.body(context).copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: selected ? palette.link : palette.text,
                      ),
                      onSelected: (_) {
                        setState(() => _cityController.text = preset);
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: _cityController,
                  label: l10n.locationCityLabel,
                  hint: l10n.locationCityHint,
                  icon: SolarIconsOutline.mapPoint,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? l10n.locationFieldRequired
                      : null,
                ),
                SizedBox(height: 12.h),
                AppTextField(
                  controller: _streetController,
                  label: l10n.locationStreetLabel,
                  hint: l10n.locationStreetHint,
                  icon: SolarIconsOutline.home2,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? l10n.locationFieldRequired
                      : null,
                ),
                SizedBox(height: 12.h),
                AppTextField(
                  controller: _detailsController,
                  label: l10n.locationDetailsLabel,
                  hint: l10n.locationDetailsHint,
                  icon: SolarIconsOutline.billList,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _confirm(),
                ),
                SizedBox(height: 18.h),
                AppButton(label: l10n.confirmLocation, onPressed: _confirm),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
