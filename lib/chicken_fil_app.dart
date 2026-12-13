import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/l10n/app_localizations.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/settings/app_settings_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/responsive_extension.dart';

class ChickenFilaApp extends StatefulWidget {
  final AppSettingsController? controller;

  const ChickenFilaApp({super.key, this.controller});

  @override
  State<ChickenFilaApp> createState() => _ChickenFilaAppState();
}

class _ChickenFilaAppState extends State<ChickenFilaApp> {
  late final AppSettingsController _ownController;

  AppSettingsController get _controller => widget.controller ?? _ownController;

  @override
  void initState() {
    super.initState();
    _ownController = AppSettingsController();
  }

  @override
  void dispose() {
    _ownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSettingsScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'Chicken Fila City Stars',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _controller.themeMode,
            locale: _controller.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRouter.onGenerateRoute,
            builder: (context, child) =>
                ResponsiveInit(child: child ?? const SizedBox.shrink()),
          );
        },
      ),
    );
  }
}
