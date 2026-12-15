import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../cart/cart_controller.dart';
import 'home_header_icon_button.dart';

class HomeHeader extends StatelessWidget {
  final String location;
  final VoidCallback onLocationTap;
  final VoidCallback onCartTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback? onAvatarTap;
  final String? avatarAsset;

  const HomeHeader({
    super.key,
    required this.location,
    required this.onLocationTap,
    required this.onCartTap,
    required this.onNotificationsTap,
    this.onAvatarTap,
    this.avatarAsset,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          customBorder: const CircleBorder(),
          onTap: onAvatarTap,
          child: Container(
            width: 46.w,
            height: 46.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: palette.accent, width: 2),
            ),
            child: ClipOval(
              child: avatarAsset != null
                  ? Image.asset(avatarAsset!, fit: BoxFit.cover)
                  : Icon(
                      SolarIconsOutline.userRounded,
                      size: 22.w,
                      color: palette.primary,
                    ),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.homeGreeting,
                style: AppTextStyles.authTitle(
                  context,
                ).copyWith(color: Colors.white, fontSize: 20.sp, height: 1.25),
              ),
              SizedBox(height: 2.h),
              InkWell(
                borderRadius: BorderRadius.circular(10.r),
                onTap: onLocationTap,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        SolarIconsOutline.mapPoint,
                        size: 16.w,
                        color: palette.accent,
                      ),
                      SizedBox(width: 4.w),
                      Flexible(
                        child: Text(
                          location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.body(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        SolarIconsOutline.altArrowDown,
                        size: 15.w,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListenableBuilder(
              listenable: CartController.instance,
              builder: (context, _) => HomeHeaderIconButton(
                icon: SolarIconsOutline.cartLargeMinimalistic,
                tooltip: l10n.cartTooltip,
                showDot: CartController.instance.items.isNotEmpty,
                onTap: onCartTap,
              ),
            ),
            SizedBox(width: 8.w),
            HomeHeaderIconButton(
              icon: SolarIconsOutline.bell,
              tooltip: l10n.notificationsTooltip,
              showDot: true,
              onTap: onNotificationsTap,
            ),
          ],
        ),
      ],
    );
  }
}
