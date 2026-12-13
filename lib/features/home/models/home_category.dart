import '../../../core/const/app_images.dart';
import '../../../core/l10n/app_localizations.dart';

class HomeCategory {
  final String id;
  final String name;
  final String imagePath;

  const HomeCategory({
    required this.id,
    required this.name,
    required this.imagePath,
  });
}

List<HomeCategory> localizedHomeCategories(AppLocalizations l10n) => [
  HomeCategory(
    id: 'burgers',
    name: l10n.catBurgers,
    imagePath: AppImages.onboarding2,
  ),
  HomeCategory(
    id: 'crispy',
    name: l10n.catCrispy,
    imagePath: AppImages.onboarding3,
  ),
  HomeCategory(
    id: 'meals',
    name: l10n.catMeals,
    imagePath: AppImages.onboarding1,
  ),
  HomeCategory(
    id: 'sandwiches',
    name: l10n.catSandwiches,
    imagePath: AppImages.onboarding2,
  ),
  HomeCategory(
    id: 'fries',
    name: l10n.catFries,
    imagePath: AppImages.onboarding3,
  ),
  HomeCategory(
    id: 'drinks',
    name: l10n.catDrinks,
    imagePath: AppImages.logo,
  ),
];
