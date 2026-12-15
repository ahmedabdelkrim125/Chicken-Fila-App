import 'package:chicken_fila_city_stars/chicken_fil_app.dart';
import 'package:chicken_fila_city_stars/core/l10n/app_localizations.dart';
import 'package:chicken_fila_city_stars/core/routing/app_router.dart';
import 'package:chicken_fila_city_stars/core/routing/app_routes.dart';
import 'package:chicken_fila_city_stars/core/settings/app_settings_controller.dart';
import 'package:chicken_fila_city_stars/core/theme/app_colors.dart';
import 'package:chicken_fila_city_stars/core/theme/app_theme.dart';
import 'package:chicken_fila_city_stars/core/utils/responsive_extension.dart';
import 'package:chicken_fila_city_stars/core/widgets/app_back_button.dart';
import 'package:chicken_fila_city_stars/core/widgets/app_preferences_bar.dart';
import 'package:chicken_fila_city_stars/core/widgets/app_snack_bar.dart';
import 'package:chicken_fila_city_stars/features/auth/forgot_password/forgot_password_page.dart';
import 'package:chicken_fila_city_stars/features/auth/login/login_page.dart';
import 'package:chicken_fila_city_stars/features/auth/signup/signup_page.dart';
import 'package:chicken_fila_city_stars/features/auth/widgets/auth_footer.dart';
import 'package:chicken_fila_city_stars/features/home/home_page.dart';
import 'package:chicken_fila_city_stars/features/home/widgets/home_categories_wheel.dart';
import 'package:chicken_fila_city_stars/features/home/widgets/home_header.dart';
import 'package:chicken_fila_city_stars/features/home/widgets/home_location_sheet.dart';
import 'package:chicken_fila_city_stars/features/home/widgets/home_search_bar.dart';
import 'package:chicken_fila_city_stars/features/main/main_shell_page.dart';
import 'package:chicken_fila_city_stars/features/main/widgets/app_floating_nav_bar.dart';
import 'package:chicken_fila_city_stars/features/onboarding/widgets/onboarding_dots.dart';
import 'package:chicken_fila_city_stars/features/splash/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:solar_icons/solar_icons.dart';

Widget _buildTestApp({
  required String initialRoute,
  AppSettingsController? controller,
}) {
  final settings = controller ?? AppSettingsController();
  return AppSettingsScope(
    controller: settings,
    child: ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: initialRoute,
          onGenerateRoute: AppRouter.onGenerateRoute,
          builder: (context, child) =>
              ResponsiveInit(child: child ?? const SizedBox.shrink()),
        );
      },
    ),
  );
}

void main() {
  testWidgets('ChickenFilaApp defaults to Arabic RTL and Light/Dark themes', (
    WidgetTester tester,
  ) async {
    final controller = AppSettingsController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(ChickenFilaApp(controller: controller));
    expect(
      Directionality.of(tester.element(find.byType(SplashPage))),
      TextDirection.rtl,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('OnboardingDots starts from the leftmost dot even in RTL', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: ResponsiveInit(
            child: const Scaffold(
              body: OnboardingDots(count: 3, index: 0, progress: 0.5),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final dots = tester.widgetList<AnimatedContainer>(
      find.descendant(
        of: find.byType(OnboardingDots),
        matching: find.byType(AnimatedContainer),
      ),
    );
    expect(dots.length, 3);

    final firstRect = tester.getRect(
      find
          .descendant(
            of: find.byType(OnboardingDots),
            matching: find.byType(AnimatedContainer),
          )
          .at(0),
    );
    final thirdRect = tester.getRect(
      find
          .descendant(
            of: find.byType(OnboardingDots),
            matching: find.byType(AnimatedContainer),
          )
          .at(2),
    );

    // Dot 0 (active/wider) must be on the left, Dot 2 on the right.
    expect(firstRect.center.dx, lessThan(thirdRect.center.dx));
    expect(firstRect.width, greaterThan(thirdRect.width));
  });

  testWidgets('LoginPage lays out labels, icons, and footer in RTL', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildTestApp(initialRoute: AppRoutes.login));
    await tester.pumpAndSettle();

    expect(
      Directionality.of(tester.element(find.byType(LoginPage))),
      TextDirection.rtl,
    );

    final screenWidth = tester.getSize(find.byType(Scaffold)).width;

    final emailLabelRect = tester.getRect(find.text('البريد الإلكتروني'));
    expect(emailLabelRect.center.dx, greaterThan(screenWidth / 2));

    final emailIconRect = tester.getRect(find.byIcon(SolarIconsOutline.letter));
    expect(emailIconRect.center.dx, greaterThan(screenWidth / 2));

    final lockIconRect = tester.getRect(find.byIcon(SolarIconsOutline.lock));
    final eyeIconRect = tester.getRect(
      find.byIcon(SolarIconsOutline.eyeClosed),
    );
    expect(lockIconRect.center.dx, greaterThan(screenWidth / 2));
    expect(eyeIconRect.center.dx, lessThan(screenWidth / 2));

    final forgotRect = tester.getRect(find.text('نسيت كلمة السر؟'));
    expect(forgotRect.center.dx, lessThan(screenWidth / 2));

    final promptRect = tester.getRect(find.text('معندكش حساب؟'));
    final actionRect = tester.getRect(find.text('أنشئ حساب جديد'));
    final sameLine = (promptRect.center.dy - actionRect.center.dy).abs() < 4;
    if (sameLine) {
      expect(promptRect.center.dx, greaterThan(actionRect.center.dx));
    } else {
      expect(promptRect.center.dy, lessThan(actionRect.center.dy));
    }

    final emailEditable = tester.widget<EditableText>(
      find.byType(EditableText).first,
    );
    expect(emailEditable.textDirection, TextDirection.ltr);
    expect(emailEditable.textAlign, TextAlign.right);
  });

  testWidgets('Toggling locale and theme switches AR/EN and Light/Dark', (
    WidgetTester tester,
  ) async {
    final controller = AppSettingsController(
      initialThemeMode: ThemeMode.light,
      initialLocale: const Locale('ar'),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      _buildTestApp(initialRoute: AppRoutes.login, controller: controller),
    );
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بيك'), findsOneWidget);
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor,
      AppPalette.light.scaffoldBackground,
    );

    // Switch to English via the preferences bar button.
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(LoginPage))),
      TextDirection.ltr,
    );

    // Switch to Dark mode via the moon button.
    await tester.tap(find.byIcon(SolarIconsOutline.moon));
    await tester.pumpAndSettle();

    expect(
      tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor,
      AppPalette.dark.scaffoldBackground,
    );
    expect(find.byIcon(SolarIconsOutline.sun2), findsOneWidget);
  });

  testWidgets(
    'AuthFooter places prompt text to the right of action label in RTL',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: ResponsiveInit(
              child: Scaffold(
                body: AuthFooter(
                  text: 'أولاً',
                  actionLabel: 'ثانياً',
                  onTap: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final promptRect = tester.getRect(find.text('أولاً'));
      final actionRect = tester.getRect(find.text('ثانياً'));
      expect(promptRect.center.dx, greaterThan(actionRect.center.dx));
    },
  );

  testWidgets(
    'SignupPage places back button on the right with right arrow and RTL footer',
    (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialRoute: AppRoutes.signup));
      await tester.pumpAndSettle();

      final screenWidth = tester.getSize(find.byType(Scaffold)).width;

      final backButtonRect = tester.getRect(find.byType(AppBackButton));
      expect(backButtonRect.center.dx, greaterThan(screenWidth / 2));
      expect(find.byIcon(SolarIconsOutline.arrowRight), findsOneWidget);

      final promptRect = tester.getRect(find.text('عندك حساب بالفعل؟'));
      final actionRect = tester.getRect(find.text('سجل دخول'));
      final sameLine = (promptRect.center.dy - actionRect.center.dy).abs() < 4;
      if (sameLine) {
        expect(promptRect.center.dx, greaterThan(actionRect.center.dx));
      } else {
        expect(promptRect.center.dy, lessThan(actionRect.center.dy));
      }

      expect(find.byType(SignupPage), findsOneWidget);
    },
  );

  testWidgets('ForgotPasswordPage places back button on the right', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(initialRoute: AppRoutes.forgotPassword),
    );
    await tester.pumpAndSettle();

    final screenWidth = tester.getSize(find.byType(Scaffold)).width;
    final backButtonRect = tester.getRect(find.byType(AppBackButton));
    expect(backButtonRect.center.dx, greaterThan(screenWidth / 2));
    expect(find.byIcon(SolarIconsOutline.arrowRight), findsOneWidget);
    expect(find.byType(ForgotPasswordPage), findsOneWidget);
  });

  testWidgets(
    'AppSnackBar shows at top with centered text and updated colors',
    (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialRoute: AppRoutes.login));
      await tester.pumpAndSettle();

      final context = tester.element(find.byType(LoginPage));
      AppSnackBar.show(context, 'تم تسجيل الدخول بنجاح');
      await tester.pump(const Duration(milliseconds: 350));

      final snackTextFinder = find.text('تم تسجيل الدخول بنجاح');
      expect(snackTextFinder, findsOneWidget);

      final textWidget = tester.widget<Text>(snackTextFinder);
      expect(textWidget.textAlign, TextAlign.center);

      final containerFinder = find.ancestor(
        of: snackTextFinder,
        matching: find.byType(Container),
      );
      final container = tester.widget<Container>(containerFinder.first);
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, AppColors.success);

      final screenHeight = tester.getSize(find.byType(Scaffold)).height;
      final snackRect = tester.getRect(containerFinder.first);
      expect(snackRect.top, lessThan(screenHeight * 0.25));

      AppSnackBar.show(context, 'حدث خطأ ما', isError: true);
      await tester.pump(const Duration(milliseconds: 350));

      final errorContainer = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('حدث خطأ ما'),
              matching: find.byType(Container),
            )
            .first,
      );
      expect(
        (errorContainer.decoration as BoxDecoration).color,
        AppColors.error,
      );

      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(find.text('حدث خطأ ما'), findsNothing);
    },
  );

  testWidgets(
    'MainShellPage renders floating GNav navbar and switches tabs in AR/EN and Light/Dark',
    (WidgetTester tester) async {
      final controller = AppSettingsController(
        initialThemeMode: ThemeMode.light,
        initialLocale: const Locale('ar'),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildTestApp(initialRoute: AppRoutes.main, controller: controller),
      );
      await tester.pumpAndSettle();

      expect(find.byType(MainShellPage), findsOneWidget);
      expect(find.byType(AppFloatingNavBar), findsOneWidget);
      expect(find.byType(GNav), findsOneWidget);

      // First tab is Home ("الرئيسية").
      final gnav = tester.widget<GNav>(find.byType(GNav));
      expect(gnav.selectedIndex, 0);
      expect(gnav.tabs.length, 4);
      expect(find.text('الرئيسية'), findsWidgets);

      // Switch to Cart, Orders, Profile tabs by tapping their GButton widgets.
      await tester.tap(find.byType(GButton).at(1));
      await tester.pumpAndSettle();
      expect(tester.widget<GNav>(find.byType(GNav)).selectedIndex, 1);

      await tester.tap(find.byType(GButton).at(2));
      await tester.pumpAndSettle();
      expect(tester.widget<GNav>(find.byType(GNav)).selectedIndex, 2);

      await tester.tap(find.byType(GButton).at(3));
      await tester.pumpAndSettle();
      expect(tester.widget<GNav>(find.byType(GNav)).selectedIndex, 3);

      // Switch to English & Dark Mode and ensure zero layout issues.
      controller.setLocale(const Locale('en'));
      controller.setThemeMode(ThemeMode.dark);
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsWidgets);
      expect(
        tester.widget<GNav>(find.byType(GNav)).tabBackgroundColor,
        AppPalette.dark.scaffoldBackground,
      );
    },
  );

  testWidgets(
    'HomePage displays header, location selector, search bar, filter icon, and moves preferences to Profile',
    (WidgetTester tester) async {
      final controller = AppSettingsController(
        initialThemeMode: ThemeMode.light,
        initialLocale: const Locale('ar'),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _buildTestApp(initialRoute: AppRoutes.main, controller: controller),
      );
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(HomeHeader), findsOneWidget);
      expect(find.byType(HomeSearchBar), findsOneWidget);

      // Preferences bar is NOT visible on HomePage; it lives on Profile tab only.
      expect(find.byType(AppPreferencesBar), findsNothing);
      expect(
        find.byType(AppPreferencesBar, skipOffstage: false),
        findsOneWidget,
      );

      // Greeting, default location, search prompt/hint, and filter icon are visible.
      expect(find.text('أهلاً، أحمد'), findsOneWidget);
      expect(find.text('أكتوبر - سيتي ستارز'), findsOneWidget);
      expect(find.text('نفسك تاكل إيه النهارده؟'), findsOneWidget);
      expect(find.text('ابحث عن وجبتك المفضلة...'), findsOneWidget);
      expect(find.byIcon(SolarIconsOutline.tuning_2), findsOneWidget);

      int selectedCategory() => tester
          .widget<HomeCategoriesWheel>(find.byType(HomeCategoriesWheel))
          .selectedIndex;

      expect(find.byType(HomeCategoriesWheel), findsOneWidget);
      expect(selectedCategory(), 0);

      await tester.ensureVisible(find.text('كريسبي'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('كريسبي'));
      await tester.pumpAndSettle();
      expect(selectedCategory(), 1);

      // Open detailed location sheet and enter custom location details.
      await tester.ensureVisible(find.text('أكتوبر - سيتي ستارز'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('أكتوبر - سيتي ستارز'));
      await tester.pumpAndSettle();
      expect(find.byType(HomeLocationSheet), findsOneWidget);
      expect(find.text('حدد عنوان التوصيل'), findsOneWidget);

      await tester.tap(find.text('الشيخ زايد - الحي الأول'));
      await tester.pump();
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'شارع النزهة عمارة 5',
      );
      await tester.tap(find.text('تأكيد العنوان'));
      await tester.pumpAndSettle();
      expect(
        find.text('الشيخ زايد - الحي الأول، شارع النزهة عمارة 5'),
        findsOneWidget,
      );

      // Tapping cart icon in HomeHeader switches tab to Cart (index 1).
      await tester.tap(
        find.descendant(
          of: find.byType(HomeHeader),
          matching: find.byIcon(SolarIconsOutline.cartLargeMinimalistic),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.widget<GNav>(find.byType(GNav)).selectedIndex, 1);

      // Switching to Profile tab (index 3) shows AppPreferencesBar.
      await tester.tap(find.byType(GButton).at(3));
      await tester.pumpAndSettle();
      expect(find.byType(AppPreferencesBar), findsOneWidget);
    },
  );
}
