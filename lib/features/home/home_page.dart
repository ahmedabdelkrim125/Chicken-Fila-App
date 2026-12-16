import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/session/user_session.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_snack_bar.dart';
import 'models/delivery_location.dart';
import 'models/home_category.dart';
import 'models/home_product.dart';
import 'widgets/home_banner_slider.dart';
import 'widgets/home_categories_wheel.dart';
import 'widgets/home_header.dart';
import 'widgets/home_hero.dart';
import 'widgets/home_location_sheet.dart';
import 'widgets/home_products_stairs.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_section_title.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onCartTap;
  final VoidCallback? onProfileTap;

  const HomePage({super.key, required this.onCartTap, this.onProfileTap});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  DeliveryLocation? _customLocation;
  final GlobalKey _productsKey = GlobalKey();
  int _selectedCategoryIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  DeliveryLocation _effectiveLocation(AppLocalizations l10n) {
    return _customLocation ??
        DeliveryLocation(cityArea: l10n.locationPresets.first);
  }

  void _orderFromBanner(int banner) {
    const categoryByBanner = [3, 0, 2];
    setState(() => _selectedCategoryIndex = categoryByBanner[banner]);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _productsKey.currentContext;
      if (target == null) return;
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        alignment: 0.1,
      );
    });
  }

  Future<void> _pickLocation() async {
    final current = _effectiveLocation(context.l10n);
    final updated = await HomeLocationSheet.show(
      context,
      initialLocation: current,
    );
    if (updated != null && mounted) {
      UserSession.instance.update(location: updated);
      setState(() => _customLocation = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentLocation = _effectiveLocation(l10n);
    final categories = localizedHomeCategories(l10n);

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final selectedId = categories[_selectedCategoryIndex].id;
    final products = localizedHomeProducts(
      isArabic,
    ).where((product) => product.categoryId == selectedId).toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Stack(
        children: [
          AdaptiveContentWrapper(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.only(bottom: 122.h),
              child: Column(
                children: [
                  HomeHero(
                    header: HomeHeader(
                      location: currentLocation.formattedSummary,
                      onAvatarTap: widget.onProfileTap,
                      onLocationTap: _pickLocation,
                      onCartTap: widget.onCartTap,
                      onNotificationsTap: () =>
                          AppSnackBar.show(context, l10n.noNotificationsYet),
                    ),
                    search: HomeSearchBar(
                      controller: _searchController,
                      onFilterTap: () =>
                          AppSnackBar.show(context, l10n.filterComingSoon),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  HomeBannerSlider(onOrder: _orderFromBanner),
                  SizedBox(height: 18.h),
                  HomeSectionTitle(title: l10n.categoriesTitle),
                  SizedBox(height: 14.h),
                  HomeCategoriesWheel(
                    categories: categories,
                    selectedIndex: _selectedCategoryIndex,
                    onCategoryChanged: (index) {
                      setState(() => _selectedCategoryIndex = index);
                    },
                  ),
                  SizedBox(height: 10.h),
                  HomeSectionTitle(key: _productsKey, title: l10n.popularTitle),
                  SizedBox(height: 14.h),
                  HomeProductsStairs(products: products),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.paddingOf(context).top,
            child: ColoredBox(color: context.palette.primary),
          ),
        ],
      ),
    );
  }
}
