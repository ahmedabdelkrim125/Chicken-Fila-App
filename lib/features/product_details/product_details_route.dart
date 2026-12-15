import 'package:flutter/material.dart';

import 'animations/product_liquid_clipper.dart';
import 'models/product_details_args.dart';
import 'product_details_page.dart';

class ProductDetailsRoute extends PageRouteBuilder<void> {
  ProductDetailsRoute({
    required ProductDetailsArgs args,
    required RouteSettings settings,
  }) : super(
          settings: settings,
          opaque: false,
          allowSnapshotting: false,
          transitionDuration: Duration(
            milliseconds: args.reduceMotion ? 0 : 680,
          ),
          reverseTransitionDuration: Duration(
            milliseconds: args.reduceMotion ? 0 : 480,
          ),
          pageBuilder: (_, animation, _) => ProductDetailsPage(
            args: args,
            animation: animation,
          ),
          transitionsBuilder: (_, animation, _, child) {
            return AnimatedBuilder(
              animation: animation,
              child: child,
              builder: (_, page) {
                final value = animation.value;
                final reveal = const Interval(
                  0,
                  0.86,
                  curve: Curves.easeInOutCubic,
                ).transform(value);

                return ClipPath(
                  clipper: ProductLiquidClipper(
                    args.origin.center,
                    reveal,
                  ),
                  child: IgnorePointer(
                    ignoring: value < 1,
                    child: page,
                  ),
                );
              },
            );
          },
        );
}
