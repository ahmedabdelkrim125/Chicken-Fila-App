import '../../../core/const/app_images.dart';
import '../../../core/l10n/app_localizations.dart';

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

const List<String> onboardingImages = [
  AppImages.onboarding1,
  AppImages.onboarding2,
  AppImages.onboarding3,
];

List<OnboardingItem> localizedOnboardingItems(AppLocalizations l10n) => [
  OnboardingItem(
    image: AppImages.onboarding1,
    title: l10n.onboardingTitle1,
    subtitle: l10n.onboardingSubtitle1,
  ),
  OnboardingItem(
    image: AppImages.onboarding2,
    title: l10n.onboardingTitle2,
    subtitle: l10n.onboardingSubtitle2,
  ),
  OnboardingItem(
    image: AppImages.onboarding3,
    title: l10n.onboardingTitle3,
    subtitle: l10n.onboardingSubtitle3,
  ),
];
