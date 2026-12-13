import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/fade_in_up.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_scaffold.dart';
import 'forgot_password_form.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthScaffold(
      showBack: true,
      child: Column(
        children: [
          FadeInUp(
            index: 0,
            child: AuthHeader(
              title: l10n.forgotTitle,
              subtitle: l10n.forgotSubtitle,
            ),
          ),
          SizedBox(height: 28.h),
          const ForgotPasswordForm(),
        ],
      ),
    );
  }
}
