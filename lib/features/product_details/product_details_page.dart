import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import 'models/product_details_args.dart';
import 'product_details_controller.dart';
import 'widgets/product_added_sheet.dart';
import 'widgets/product_bottom_bar.dart';
import 'widgets/product_content.dart';
import 'widgets/product_header.dart';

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

  Future<void> _add() async {
    FocusScope.of(context).unfocus();
    if (!controller.addToCart()) return;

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
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.scaffoldBackground,
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          ProductHeader(controller: controller, animation: widget.animation),
          SliverToBoxAdapter(
            child: ListenableBuilder(
              listenable: controller,
              builder: (_, _) => ProductContent(controller: controller),
            ),
          ),
        ],
      ),
      bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
          ? null
          : ListenableBuilder(
              listenable: controller,
              builder: (_, _) => ProductBottomBar(
                controller: controller,
                onAdd: _add,
              ),
            ),
    );
  }
}
