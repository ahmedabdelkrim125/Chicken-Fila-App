import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/fade_in_up.dart';
import '../widgets/auth_footer.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_scaffold.dart';
import 'signup_form.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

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
              title: l10n.signupTitle,
              subtitle: l10n.signupSubtitle,
              logoWidth: 110.w,
            ),
          ),
          SizedBox(height: 24.h),
          const SignupForm(),
          SizedBox(height: 20.h),
          FadeInUp(
            index: 7,
            child: AuthFooter(
              text: l10n.haveAccountPrompt,
              actionLabel: l10n.loginLink,
              onTap: () => Navigator.of(context).maybePop(),
            ),
          ),
        ],
      ),
    );
  }
}
