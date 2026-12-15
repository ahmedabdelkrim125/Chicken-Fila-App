import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/responsive_extension.dart';
import '../../product_details/models/product_details_args.dart';
import '../models/home_product.dart';
import 'home_product_action.dart';
import 'home_product_meta.dart';

class HomeProductCard extends StatefulWidget {
  final HomeProduct product;
  final bool highlighted;

  const HomeProductCard({
    super.key,
    required this.product,
    this.highlighted = false,
  });

  @override
  State<HomeProductCard> createState() => _HomeProductCardState();
}

class _HomeProductCardState extends State<HomeProductCard> {
  final _imageKey = GlobalKey();
  bool _opening = false;
  bool _pressed = false;

  Future<void> _open() async {
    if (_opening) return;

    final box = _imageKey.currentContext?.findRenderObject();
    final overlay = Navigator.of(context).overlay?.context.findRenderObject();

    if (box is! RenderBox || overlay is! RenderBox || !box.hasSize) {
      return;
    }

    final origin = box.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    ) & box.size;

    HapticFeedback.selectionClick();
    setState(() => _opening = true);

    try {
      await Navigator.of(context).pushNamed(
        AppRoutes.productDetails,
        arguments: ProductDetailsArgs(
          product: widget.product,
          origin: origin,
          reduceMotion: MediaQuery.disableAnimationsOf(context),
        ),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final palette = context.palette;
    final active = widget.highlighted;
    final muted = active ? Colors.white70 : palette.textSecondary;

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1,
      duration: const Duration(milliseconds: 110),
      child: GestureDetector(
        onTap: _open,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              margin: EdgeInsets.only(top: 48.w),
              padding: EdgeInsets.fromLTRB(14.w, 68.w, 14.w, 14.w),
              decoration: BoxDecoration(
                color: active ? palette.primary : palette.surface,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(80.r),
                  bottom: Radius.circular(26.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: palette.primary.withValues(alpha: 0.1),
                    blurRadius: 22,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.fieldLabel(context).copyWith(
                      fontSize: 16.sp,
                      color: active ? Colors.white : palette.text,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body(context).copyWith(
                      fontSize: 12.sp,
                      color: muted,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  HomeProductMeta(product: product, color: muted),
                  SizedBox(height: 12.h),
                  HomeProductAction(
                    price: product.price,
                    highlighted: active,
                    onTap: _open,
                  ),
                ],
              ),
            ),
            SizedBox.square(
              key: _imageKey,
              dimension: 112.w,
              child: Image.asset(product.imagePath, fit: BoxFit.contain),
            ),
          ],
        ),
      ),
    );
  }
}
