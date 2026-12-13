import '../../../core/const/app_images.dart';

class OnboardingItem {
  final String image;
  final String title;
  final String subtitle;

  const OnboardingItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

const List<OnboardingItem> onboardingItems = [
  OnboardingItem(
    image: AppImages.onboarding1,
    title: 'اطلب وجبتك في ثواني',
    subtitle: 'اختار من المنيو اللي يعجبك وضيفه للسلة وتابع طلبك لحد ما يوصلك',
  ),
  OnboardingItem(
    image: AppImages.onboarding2,
    title: 'ساندوتشات مقرمشة وطازة',
    subtitle: 'بنحضّرها لحظة طلبك بأجود المكونات وصوص مخصوص يخليك تطلبها تاني',
  ),
  OnboardingItem(
    image: AppImages.onboarding3,
    title: 'كل اللي نفسك فيه في مكان واحد',
    subtitle: 'بطاطس وكريسبي ومشروبات وصوصات متنوعة تكمل بيها وجبتك',
  ),
];
