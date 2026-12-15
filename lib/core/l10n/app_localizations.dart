import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static const List<Locale> supportedLocales = [Locale('ar'), Locale('en')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final instance = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    assert(instance != null, 'No AppLocalizations found in context');
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  bool get isArabic => locale.languageCode == 'ar';

  static const Map<String, Map<String, String>> _values = {
    'ar': {
      'appName': 'Chicken Fila City Stars',
      'switchLanguageLabel': 'EN',
      'languageTooltip': 'تغيير اللغة',
      'themeTooltip': 'تغيير المظهر',
      'skip': 'تخطي',
      'next': 'التالي',
      'startNow': 'ابدأ الآن',
      'onboardingTitle1': 'اطلب وجبتك في ثواني',
      'onboardingSubtitle1':
          'اختار من المنيو اللي يعجبك وضيفه للسلة وتابع طلبك لحد ما يوصلك',
      'onboardingTitle2': 'ساندوتشات مقرمشة وطازة',
      'onboardingSubtitle2':
          'بنحضّرها لحظة طلبك بأجود المكونات وصوص مخصوص يخليك تطلبها تاني',
      'onboardingTitle3': 'كل اللي نفسك فيه في مكان واحد',
      'onboardingSubtitle3':
          'بطاطس وكريسبي ومشروبات وصوصات متنوعة تكمل بيها وجبتك',
      'loginTitle': 'أهلاً بيك',
      'loginSubtitle': 'سجل دخولك وكمل طلبك من فرع سيتي ستارز أكتوبر',
      'emailLabel': 'البريد الإلكتروني',
      'emailHint': 'example@email.com',
      'passwordLabel': 'كلمة السر',
      'passwordHint': 'اكتب كلمة السر',
      'forgotPassword': 'نسيت كلمة السر؟',
      'loginButton': 'تسجيل الدخول',
      'loggingIn': 'جاري تسجيل الدخول',
      'loginSuccess': 'تم تسجيل الدخول بنجاح',
      'noAccountPrompt': 'معندكش حساب؟',
      'createAccountLink': 'أنشئ حساب جديد',
      'signupTitle': 'إنشاء حساب جديد',
      'signupSubtitle': 'انضم لعيلة تشيكن فيلا واطلب وجبتك المفضلة في ثواني',
      'nameLabel': 'الاسم',
      'nameHint': 'اكتب اسمك',
      'phoneLabel': 'رقم الموبايل',
      'phoneHint': '01xxxxxxxxx',
      'signupPasswordHint': '8 حروف على الأقل بأرقام',
      'confirmPasswordLabel': 'تأكيد كلمة السر',
      'confirmPasswordHint': 'اكتب كلمة السر تاني',
      'signupButton': 'إنشاء الحساب',
      'creatingAccount': 'جاري إنشاء الحساب',
      'signupSuccess': 'تم إنشاء حسابك بنجاح',
      'haveAccountPrompt': 'عندك حساب بالفعل؟',
      'loginLink': 'سجل دخول',
      'forgotTitle': 'نسيت كلمة السر؟',
      'forgotSubtitle':
          'اكتب بريدك الإلكتروني وهنبعتلك رابط تعيين كلمة سر جديدة',
      'sendResetLink': 'إرسال الرابط',
      'sendingResetLink': 'جاري إرسال الرابط',
      'resetLinkSent': 'تم إرسال الرابط على بريدك الإلكتروني',
      'fieldRequired': 'هذا الحقل مطلوب',
      'nameRequired': 'من فضلك أدخل اسمك',
      'nameTooShort': 'الاسم لازم يكون 3 حروف على الأقل',
      'emailRequired': 'من فضلك أدخل بريدك الإلكتروني',
      'emailInvalid': 'البريد الإلكتروني غير صحيح',
      'phoneRequired': 'من فضلك أدخل رقم الموبايل',
      'phoneInvalid': 'رقم الموبايل غير صحيح',
      'passwordRequired': 'من فضلك أدخل كلمة السر',
      'passwordTooShort': 'كلمة السر لازم تكون 8 حروف على الأقل',
      'passwordNeedsLetterAndDigit': 'كلمة السر لازم تحتوي على حروف وأرقام',
      'confirmPasswordRequired': 'من فضلك أكد كلمة السر',
      'passwordsDoNotMatch': 'كلمتا السر غير متطابقتين',
      'navHome': 'الرئيسية',
      'navCart': 'السلة',
      'navOrders': 'طلباتي',
      'navProfile': 'حسابي',
      'homeGreeting': 'أهلاً، أحمد',
      'deliverTo': 'التوصيل إلى',
      'chooseLocationTitle': 'حدد عنوان التوصيل',
      'locationCityLabel': 'المدينة / المنطقة',
      'locationCityHint': 'مثال: مصر، الشيخ زايد - الحي الأول',
      'locationStreetLabel': 'الشارع / العمارة',
      'locationStreetHint': 'مثال: شارع التحرير، عمارة 12',
      'locationDetailsLabel': 'تفاصيل إضافية (اختياري)',
      'locationDetailsHint': 'الدور، الشقة، أو علامة مميزة',
      'confirmLocation': 'تأكيد العنوان',
      'locationFieldRequired': 'من فضلك اكتب هذا البيان',
      'locationPresetCityStars': 'أكتوبر - سيتي ستارز',
      'locationPresetFirstDistrict': 'أكتوبر - الحي الأول',
      'locationPresetZayed': 'الشيخ زايد - الحي الأول',
      'locationPresetHosary': 'أكتوبر - ميدان الحصري',
      'homeSearchPrompt': 'نفسك تاكل إيه النهارده؟',
      'searchHint': 'ابحث عن وجبتك المفضلة...',
      'cartTooltip': 'السلة',
      'notificationsTooltip': 'الإشعارات',
      'filterTooltip': 'فلترة',
      'noNotificationsYet': 'مفيش إشعارات جديدة دلوقتي',
      'filterComingSoon': 'سيتم ربط الفلاتر بقائمة الطعام قريباً',
      'categoriesTitle': 'فئات الأكل',
      'popularTitle': 'الأكثر طلباً',
      'orderNow': 'اطلب الآن',
      'minutes': 'د',
      'calories': 'سعرة',
      'emptyCart': 'السلة فاضية، ضيف أكلك من الرئيسية',
      'total': 'الإجمالي',
      'currency': 'ج.م',
      'selectedCategoryPrefix': 'الفئة المختارة:',
      'catBurgers': 'برجر',
      'catCrispy': 'كريسبي',
      'catMeals': 'وجبات',
      'catSandwiches': 'ساندوتشات',
      'catFries': 'بطاطس',
      'catDrinks': 'مشروبات',
    },
    'en': {
      'appName': 'Chicken Fila City Stars',
      'switchLanguageLabel': 'عربي',
      'languageTooltip': 'Switch language',
      'themeTooltip': 'Toggle theme',
      'skip': 'Skip',
      'next': 'Next',
      'startNow': 'Get Started',
      'onboardingTitle1': 'Order Your Meal in Seconds',
      'onboardingSubtitle1':
          'Pick your favorites from the menu, add to cart, and track your order until it arrives',
      'onboardingTitle2': 'Crispy & Fresh Sandwiches',
      'onboardingSubtitle2':
          'Prepared fresh when you order with top ingredients and a signature sauce you will crave again',
      'onboardingTitle3': 'Everything You Crave in One Place',
      'onboardingSubtitle3':
          'Fries, crispy tenders, drinks, and assorted sauces to complete your meal',
      'loginTitle': 'Welcome Back',
      'loginSubtitle':
          'Sign in to continue your order from City Stars October branch',
      'emailLabel': 'Email Address',
      'emailHint': 'example@email.com',
      'passwordLabel': 'Password',
      'passwordHint': 'Enter your password',
      'forgotPassword': 'Forgot Password?',
      'loginButton': 'Sign In',
      'loggingIn': 'Signing in...',
      'loginSuccess': 'Signed in successfully',
      'noAccountPrompt': "Don't have an account?",
      'createAccountLink': 'Create Account',
      'signupTitle': 'Create New Account',
      'signupSubtitle':
          'Join the Chicken Fila family and order your favorite meal in seconds',
      'nameLabel': 'Full Name',
      'nameHint': 'Enter your name',
      'phoneLabel': 'Phone Number',
      'phoneHint': '01xxxxxxxxx',
      'signupPasswordHint': 'At least 8 characters with numbers',
      'confirmPasswordLabel': 'Confirm Password',
      'confirmPasswordHint': 'Re-enter your password',
      'signupButton': 'Create Account',
      'creatingAccount': 'Creating account...',
      'signupSuccess': 'Account created successfully',
      'haveAccountPrompt': 'Already have an account?',
      'loginLink': 'Sign In',
      'forgotTitle': 'Forgot Password?',
      'forgotSubtitle':
          'Enter your email address and we will send you a password reset link',
      'sendResetLink': 'Send Reset Link',
      'sendingResetLink': 'Sending reset link...',
      'resetLinkSent': 'Reset link sent to your email',
      'fieldRequired': 'This field is required',
      'nameRequired': 'Please enter your name',
      'nameTooShort': 'Name must be at least 3 characters',
      'emailRequired': 'Please enter your email address',
      'emailInvalid': 'Please enter a valid email address',
      'phoneRequired': 'Please enter your phone number',
      'phoneInvalid': 'Please enter a valid phone number',
      'passwordRequired': 'Please enter your password',
      'passwordTooShort': 'Password must be at least 8 characters',
      'passwordNeedsLetterAndDigit':
          'Password must include letters and numbers',
      'confirmPasswordRequired': 'Please confirm your password',
      'passwordsDoNotMatch': 'Passwords do not match',
      'navHome': 'Home',
      'navCart': 'Cart',
      'navOrders': 'Orders',
      'navProfile': 'Profile',
      'homeGreeting': 'Hello, Ahmed',
      'deliverTo': 'Deliver to',
      'chooseLocationTitle': 'Set Delivery Location',
      'locationCityLabel': 'City / Area',
      'locationCityHint': 'e.g. Egypt, Sheikh Zayed - 1st District',
      'locationStreetLabel': 'Street / Building',
      'locationStreetHint': 'e.g. El Tahrir St, Building 12',
      'locationDetailsLabel': 'Extra Details (Optional)',
      'locationDetailsHint': 'Floor, apartment, or landmark',
      'confirmLocation': 'Confirm Location',
      'locationFieldRequired': 'Please enter this field',
      'locationPresetCityStars': 'October - City Stars',
      'locationPresetFirstDistrict': 'October - 1st District',
      'locationPresetZayed': 'Sheikh Zayed - 1st District',
      'locationPresetHosary': 'October - El Hosary',
      'homeSearchPrompt': 'What are you craving today?',
      'searchHint': 'Search your favorite meal...',
      'cartTooltip': 'Cart',
      'notificationsTooltip': 'Notifications',
      'filterTooltip': 'Filter',
      'noNotificationsYet': 'No new notifications right now',
      'filterComingSoon': 'Menu filters will connect once menu items are added',
      'categoriesTitle': 'Food Categories',
      'popularTitle': 'Most Popular',
      'orderNow': 'Order Now',
      'minutes': 'min',
      'calories': 'kcal',
      'emptyCart': 'Your cart is empty, add food from Home',
      'total': 'Total',
      'currency': 'EGP',
      'selectedCategoryPrefix': 'Selected:',
      'catBurgers': 'Burgers',
      'catCrispy': 'Crispy',
      'catMeals': 'Meals',
      'catSandwiches': 'Sandwiches',
      'catFries': 'Fries',
      'catDrinks': 'Drinks',
    },
  };

  String _text(String key) {
    final lang = _values.containsKey(locale.languageCode)
        ? locale.languageCode
        : 'ar';
    return _values[lang]![key]!;
  }

  String get appName => _text('appName');
  String get switchLanguageLabel => _text('switchLanguageLabel');
  String get languageTooltip => _text('languageTooltip');
  String get themeTooltip => _text('themeTooltip');
  String get skip => _text('skip');
  String get next => _text('next');
  String get startNow => _text('startNow');
  String get onboardingTitle1 => _text('onboardingTitle1');
  String get onboardingSubtitle1 => _text('onboardingSubtitle1');
  String get onboardingTitle2 => _text('onboardingTitle2');
  String get onboardingSubtitle2 => _text('onboardingSubtitle2');
  String get onboardingTitle3 => _text('onboardingTitle3');
  String get onboardingSubtitle3 => _text('onboardingSubtitle3');
  String get loginTitle => _text('loginTitle');
  String get loginSubtitle => _text('loginSubtitle');
  String get emailLabel => _text('emailLabel');
  String get emailHint => _text('emailHint');
  String get passwordLabel => _text('passwordLabel');
  String get passwordHint => _text('passwordHint');
  String get forgotPassword => _text('forgotPassword');
  String get loginButton => _text('loginButton');
  String get loggingIn => _text('loggingIn');
  String get loginSuccess => _text('loginSuccess');
  String get noAccountPrompt => _text('noAccountPrompt');
  String get createAccountLink => _text('createAccountLink');
  String get signupTitle => _text('signupTitle');
  String get signupSubtitle => _text('signupSubtitle');
  String get nameLabel => _text('nameLabel');
  String get nameHint => _text('nameHint');
  String get phoneLabel => _text('phoneLabel');
  String get phoneHint => _text('phoneHint');
  String get signupPasswordHint => _text('signupPasswordHint');
  String get confirmPasswordLabel => _text('confirmPasswordLabel');
  String get confirmPasswordHint => _text('confirmPasswordHint');
  String get signupButton => _text('signupButton');
  String get creatingAccount => _text('creatingAccount');
  String get signupSuccess => _text('signupSuccess');
  String get haveAccountPrompt => _text('haveAccountPrompt');
  String get loginLink => _text('loginLink');
  String get forgotTitle => _text('forgotTitle');
  String get forgotSubtitle => _text('forgotSubtitle');
  String get sendResetLink => _text('sendResetLink');
  String get sendingResetLink => _text('sendingResetLink');
  String get resetLinkSent => _text('resetLinkSent');
  String get fieldRequired => _text('fieldRequired');
  String get nameRequired => _text('nameRequired');
  String get nameTooShort => _text('nameTooShort');
  String get emailRequired => _text('emailRequired');
  String get emailInvalid => _text('emailInvalid');
  String get phoneRequired => _text('phoneRequired');
  String get phoneInvalid => _text('phoneInvalid');
  String get passwordRequired => _text('passwordRequired');
  String get passwordTooShort => _text('passwordTooShort');
  String get passwordNeedsLetterAndDigit =>
      _text('passwordNeedsLetterAndDigit');
  String get confirmPasswordRequired => _text('confirmPasswordRequired');
  String get passwordsDoNotMatch => _text('passwordsDoNotMatch');
  String get navHome => _text('navHome');
  String get navCart => _text('navCart');
  String get navOrders => _text('navOrders');
  String get navProfile => _text('navProfile');
  String get homeGreeting => _text('homeGreeting');
  String get deliverTo => _text('deliverTo');
  String get chooseLocationTitle => _text('chooseLocationTitle');
  String get locationCityLabel => _text('locationCityLabel');
  String get locationCityHint => _text('locationCityHint');
  String get locationStreetLabel => _text('locationStreetLabel');
  String get locationStreetHint => _text('locationStreetHint');
  String get locationDetailsLabel => _text('locationDetailsLabel');
  String get locationDetailsHint => _text('locationDetailsHint');
  String get confirmLocation => _text('confirmLocation');
  String get locationFieldRequired => _text('locationFieldRequired');
  List<String> get locationPresets => [
    _text('locationPresetCityStars'),
    _text('locationPresetFirstDistrict'),
    _text('locationPresetZayed'),
    _text('locationPresetHosary'),
  ];
  String get homeSearchPrompt => _text('homeSearchPrompt');
  String get searchHint => _text('searchHint');
  String get cartTooltip => _text('cartTooltip');
  String get notificationsTooltip => _text('notificationsTooltip');
  String get filterTooltip => _text('filterTooltip');
  String get noNotificationsYet => _text('noNotificationsYet');
  String get filterComingSoon => _text('filterComingSoon');
  String get minutes => _text('minutes');
  String get calories => _text('calories');
  String get emptyCart => _text('emptyCart');
  String get total => _text('total');
  String get orderNow => _text('orderNow');
  String get popularTitle => _text('popularTitle');
  String get currency => _text('currency');
  String get categoriesTitle => _text('categoriesTitle');
  String get selectedCategoryPrefix => _text('selectedCategoryPrefix');
  String get catBurgers => _text('catBurgers');
  String get catCrispy => _text('catCrispy');
  String get catMeals => _text('catMeals');
  String get catSandwiches => _text('catSandwiches');
  String get catFries => _text('catFries');
  String get catDrinks => _text('catDrinks');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'ar' || locale.languageCode == 'en';

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(covariant _AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
