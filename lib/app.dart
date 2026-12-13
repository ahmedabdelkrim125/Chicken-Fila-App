import 'package:flutter/material.dart';
import 'core/const/app_colors.dart';
import 'core/routing/app_router.dart';
import 'core/routing/app_routes.dart';
import 'core/utils/responsive_extension.dart';

class ChickenFilaApp extends StatelessWidget {
  const ChickenFilaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chicken Fila City Stars',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Tajawal',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          surface: AppColors.background,
        ),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
      builder: (context, child) =>
          ResponsiveInit(child: child ?? const SizedBox.shrink()),
    );
  }
}
