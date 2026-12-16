import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../../core/session/user_session.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/utils/validation.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_loading_dialog.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/fade_in_up.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.l10n;
    AppLoadingDialog.show(context, l10n.loggingIn);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    AppLoadingDialog.hide(context);
    if (UserSession.instance.email.isEmpty) {
      UserSession.instance.update(email: _email.text.trim());
    }
    AppSnackBar.show(context, l10n.loginSuccess);
    Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.main, (_) => false);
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
              validator: (v) => Validation.email(v, l10n),
            ),
          ),
          SizedBox(height: 16.h),
          FadeInUp(
            index: 2,
            child: AppTextField(
              controller: _password,
              label: l10n.passwordLabel,
              hint: l10n.passwordHint,
              icon: SolarIconsOutline.lock,
              isPassword: true,
              textDirection: TextDirection.ltr,
              textInputAction: TextInputAction.done,
              validator: (v) => Validation.loginPassword(v, l10n),
              onSubmitted: (_) => _submit(),
            ),
          ),
          FadeInUp(
            index: 3,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.forgotPassword),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 10.h,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l10n.forgotPassword,
                  style: AppTextStyles.link(context),
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          FadeInUp(
            index: 4,
            child: AppButton(label: l10n.loginButton, onPressed: _submit),
          ),
        ],
      ),
    );
  }
}
