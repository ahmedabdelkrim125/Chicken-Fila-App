import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/utils/validation.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_loading_dialog.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/fade_in_up.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.l10n;
    AppLoadingDialog.show(context, l10n.sendingResetLink);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    AppLoadingDialog.hide(context);
    AppSnackBar.show(context, l10n.resetLinkSent);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          FadeInUp(
            index: 1,
            child: AppTextField(
              controller: _email,
              label: l10n.emailLabel,
              hint: l10n.emailHint,
              icon: SolarIconsOutline.letter,
              keyboardType: TextInputType.emailAddress,
              textDirection: TextDirection.ltr,
              hintTextDirection: TextDirection.ltr,
              textInputAction: TextInputAction.done,
              validator: (v) => Validation.email(v, l10n),
              onSubmitted: (_) => _submit(),
            ),
          ),
          SizedBox(height: 24.h),
          FadeInUp(
            index: 2,
            child: AppButton(label: l10n.sendResetLink, onPressed: _submit),
          ),
        ],
      ),
    );
  }
}
