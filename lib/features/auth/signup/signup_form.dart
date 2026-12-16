import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/session/user_session.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/utils/validation.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_loading_dialog.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/fade_in_up.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.l10n;
    AppLoadingDialog.show(context, l10n.creatingAccount);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    AppLoadingDialog.hide(context);
    UserSession.instance.update(
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
    );
    AppSnackBar.show(context, l10n.signupSuccess);
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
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
              controller: _name,
              label: l10n.nameLabel,
              hint: l10n.nameHint,
              icon: SolarIconsOutline.userRounded,
              validator: (v) => Validation.name(v, l10n),
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            index: 2,
            child: AppTextField(
              controller: _phone,
              label: l10n.phoneLabel,
              hint: l10n.phoneHint,
              icon: SolarIconsOutline.phone,
              maxLength: 11,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              hintTextDirection: TextDirection.ltr,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (v) => Validation.phone(v, l10n),
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            index: 3,
            child: AppTextField(
              controller: _email,
              label: l10n.emailLabel,
              hint: l10n.emailHint,
              icon: SolarIconsOutline.letter,
              keyboardType: TextInputType.emailAddress,
              textDirection: TextDirection.ltr,
              hintTextDirection: TextDirection.ltr,
              validator: (v) => Validation.email(v, l10n),
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            index: 4,
            child: AppTextField(
              controller: _password,
              label: l10n.passwordLabel,
              hint: l10n.signupPasswordHint,
              icon: SolarIconsOutline.lock,
              isPassword: true,
              textDirection: TextDirection.ltr,
              validator: (v) => Validation.password(v, l10n),
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            index: 5,
            child: AppTextField(
              controller: _confirm,
              label: l10n.confirmPasswordLabel,
              hint: l10n.confirmPasswordHint,
              icon: SolarIconsOutline.lock,
              isPassword: true,
              textDirection: TextDirection.ltr,
              textInputAction: TextInputAction.done,
              validator: Validation.confirmPassword(() => _password.text, l10n),
              onSubmitted: (_) => _submit(),
            ),
          ),
          SizedBox(height: 24.h),
          FadeInUp(
            index: 6,
            child: AppButton(label: l10n.signupButton, onPressed: _submit),
          ),
        ],
      ),
    );
  }
}
