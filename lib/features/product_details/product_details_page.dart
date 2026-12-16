import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import 'models/product_details_args.dart';
import 'product_details_controller.dart';
import 'widgets/product_added_sheet.dart';
import 'widgets/product_bottom_bar.dart';
import 'widgets/product_content.dart';
import 'widgets/product_hero.dart';
import 'widgets/product_top_bar.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductDetailsArgs args;
  final Animation<double> animation;

  const ProductDetailsPage({
    super.key,
    required this.args,
    required this.animation,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late final controller = ProductDetailsController(widget.args.product);
  final scroll = ScrollController();
  final offset = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    scroll.addListener(() {
      offset.value = scroll.hasClients ? scroll.offset : 0;
    });
  }

  Future<void> _add() async {
    FocusScope.of(context).unfocus();
    if (!controller.addToCart()) return;
    HapticFeedback.mediumImpact();

    await Future<void>.delayed(const Duration(milliseconds: 750));
    if (!mounted) return;

    final result = await showModalBottomSheet<AddedAction>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: context.palette.surface,
      builder: (_) => ProductAddedSheet(controller: controller),
    );

    if (!mounted) return;
    controller.release();

    if (result == AddedAction.cart) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.cart);
    } else if (result == AddedAction.shopping) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    scroll.dispose();
    offset.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final screen = MediaQuery.sizeOf(context);
    final heroHeight = math.max(310.0, screen.height * 0.43);

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: heroHeight + 40,
            child: ColoredBox(color: palette.primary),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<double>(
              valueListenable: offset,
              builder: (_, value, child) {
                final fade = (value / heroHeight).clamp(0.0, 1.0);
                return Opacity(
                  opacity: 1 - fade * 0.9,
                  child: Transform.scale(scale: 1 - fade * 0.2, child: child),
                );
              },
              child: ListenableBuilder(
                listenable: controller,
                builder: (_, _) {
                  final sizes = controller.sizes;
                  final index = sizes.indexOf(controller.size);
                  final sizeScale = sizes.length < 2
                      ? 1.0
                      : 0.88 + 0.2 * index / (sizes.length - 1);
                  final spiceIndex = controller.spice == null
                      ? 0
                      : controller.spices.indexOf(controller.spice!);
                  return ProductHero(
                    imagePath: controller.product.imagePath,
                    route: widget.animation,
                    sizeScale: sizeScale,
                    embers: controller.spices.length < 2 ? 0 : spiceIndex * 9,
                    height: heroHeight,
                  );
                },
              ),
            ),
          ),
          CustomScrollView(
            controller: scroll,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: heroHeight - 34)),
              SliverToBoxAdapter(
                child: ListenableBuilder(
                  listenable: controller,
                  builder: (_, _) => ProductContent(controller: controller),
                ),
              ),
            ],
          ),
          ProductTopBar(controller: controller),
          if (MediaQuery.viewInsetsOf(context).bottom == 0)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ListenableBuilder(
                listenable: controller,
                builder: (_, _) =>
                    ProductBottomBar(controller: controller, onAdd: _add),
              ),
            ),
        ],
      ),
    );
  }
}
