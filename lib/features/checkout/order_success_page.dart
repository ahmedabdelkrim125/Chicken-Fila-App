import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive_extension.dart';
import 'models/order_receipt.dart';
import 'widgets/receipt_paper.dart';
import 'widgets/receipt_printer.dart';

class _PrinterCurve extends Curve {
  const _PrinterCurve();

  @override
  double transformInternal(double t) {
    const ticks = 36.0;
    final eased = Curves.easeInOutSine.transform(t) * ticks;
    final whole = eased.floorToDouble();
    return (whole + Curves.easeOutCubic.transform(eased - whole)) / ticks;
  }
}

class OrderSuccessPage extends StatefulWidget {
  final OrderReceipt receipt;

  const OrderSuccessPage({super.key, required this.receipt});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4200),
  );
  late final Animation<double> _slide = CurvedAnimation(
    parent: _controller,
    curve: const _PrinterCurve(),
  );

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) HapticFeedback.mediumImpact();
    });
    Future<void>.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _home() {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.main, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.l10n.isArabic;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: context.palette.scaffoldBackground,
        body: SafeArea(
          child: AdaptiveContentWrapper(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(22.w, 20.w, 22.w, 40.w),
              child: Column(
                children: [
                  ReceiptPrinter(
                    receipt: widget.receipt,
                    progress: _controller,
                    arabic: ar,
                    onHome: _home,
                  ),
                  Transform.translate(
                    offset: Offset(0, -6.w),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      child: ClipRect(
                        child: AnimatedBuilder(
                          animation: _slide,
                          builder: (context, child) => FractionalTranslation(
                            translation: Offset(0, _slide.value - 1),
                            child: child,
                          ),
                          child: ReceiptPaper(
                            receipt: widget.receipt,
                            arabic: ar,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
