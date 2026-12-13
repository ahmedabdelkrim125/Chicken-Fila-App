import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../../core/widgets/app_snack_bar.dart';
import 'models/delivery_location.dart';
import 'models/home_category.dart';
import 'widgets/home_categories_dial.dart';
import 'widgets/home_header.dart';
import 'widgets/home_location_sheet.dart';
import 'widgets/home_search_bar.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onCartTap;
  final VoidCallback? onProfileTap;

  const HomePage({
    super.key,
    required this.onCartTap,
    this.onProfileTap,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  DeliveryLocation? _customLocation;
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

  Future<void> _pickLocation() async {
    final current = _effectiveLocation(context.l10n);
    final updated = await HomeLocationSheet.show(
      context,
      initialLocation: current,
    );
    if (updated != null && mounted) {
      setState(() => _customLocation = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentLocation = _effectiveLocation(l10n);
    final categories = localizedHomeCategories(l10n);

    return SafeArea(
      bottom: false,
      child: AdaptiveContentWrapper(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 108.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                location: currentLocation.formattedSummary,
                onAvatarTap: widget.onProfileTap,
                onLocationTap: _pickLocation,
                onCartTap: widget.onCartTap,
                onNotificationsTap: () =>
                    AppSnackBar.show(context, l10n.noNotificationsYet),
              ),
              SizedBox(height: 18.h),
              HomeSearchBar(
                controller: _searchController,
                onFilterTap: () =>
                    AppSnackBar.show(context, l10n.filterComingSoon),
              ),
              SizedBox(height: 22.h),
              HomeCategoriesDial(
                categories: categories,
                selectedIndex: _selectedCategoryIndex,
                onCategoryChanged: (index) {
                  setState(() => _selectedCategoryIndex = index);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
