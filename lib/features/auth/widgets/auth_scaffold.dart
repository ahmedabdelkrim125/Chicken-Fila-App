import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/app_preferences_bar.dart';

class AuthScaffold extends StatelessWidget {
  final Widget child;
  final bool showBack;

  const AuthScaffold({super.key, required this.child, this.showBack = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.scaffoldBackground,
      body: SafeArea(
        child: AdaptiveContentWrapper(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
            child: Column(
              children: [
                SizedBox(
                  height: 48.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (showBack)
                        const AppBackButton()
                      else
                        const SizedBox.shrink(),
                      const AppPreferencesBar(),
                    ],
                  ),
                ),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
