import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/responsive_extension.dart';
import '../../../../core/widgets/fade_in_up.dart';
import '../widgets/auth_footer.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_scaffold.dart';
import 'login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AuthScaffold(
      child: Column(
        children: [
          FadeInUp(
            index: 0,
            child: AuthHeader(
              title: l10n.loginTitle,
              subtitle: l10n.loginSubtitle,
            ),
          ),
          SizedBox(height: 28.h),
          const LoginForm(),
          SizedBox(height: 20.h),
          FadeInUp(
            index: 5,
            child: AuthFooter(
              text: l10n.noAccountPrompt,
              actionLabel: l10n.createAccountLink,
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.signup),
            ),
          ),
        ],
      ),
    );
  }
}
