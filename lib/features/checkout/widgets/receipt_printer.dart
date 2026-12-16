import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

import '../../../core/const/app_images.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/order_receipt.dart';
import 'receipt_ink.dart';

class ReceiptPrinter extends StatelessWidget {
  final OrderReceipt receipt;
  final Animation<double> progress;
  final bool arabic;
  final VoidCallback onHome;

  const ReceiptPrinter({
    super.key,
    required this.receipt,
    required this.progress,
    required this.arabic,
    required this.onHome,
  });

  @override
  Widget build(BuildContext context) {
    final currency = arabic ? 'ج.م' : 'EGP';

    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 14.w, 14.w, 0),
      decoration: BoxDecoration(
        color: ReceiptInk.body,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 38.w,
                height: 38.w,
                padding: EdgeInsets.all(5.w),
                decoration: BoxDecoration(
                  color: ReceiptInk.paper,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Image.asset(AppImages.logo),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: onHome,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white12,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                ),
                icon: Icon(SolarIconsOutline.home2, size: 18.w),
                label: Text(arabic ? 'الرئيسية' : 'Home'),
              ),
            ],
          ),
          SizedBox(height: 12.w),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: ReceiptInk.panel,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            receipt.id,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            arabic
                                ? '${receipt.itemCount} عناصر'
                                : '${receipt.itemCount} items',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          arabic ? 'الإجمالي' : 'Total',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 13.sp,
                          ),
                        ),
                        Text(
                          '${receipt.total} $currency',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 14.w),
                AnimatedBuilder(
                  animation: progress,
                  builder: (context, _) {
                    final done = progress.status == AnimationStatus.completed;
                    return Row(
                      children: [
                        SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: done
                              ? Icon(
                                  SolarIconsBold.checkCircle,
                                  color: Colors.greenAccent,
                                  size: 20.w,
                                )
                              : const CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white70,
                                ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          done
                              ? (arabic
                                    ? 'فاتورتك جاهزة'
                                    : 'Your receipt is ready')
                              : (arabic
                                    ? 'بنطبع فاتورتك...'
                                    : 'Printing your receipt...'),
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 14.w),
          Container(
            height: 10.w,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(8.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
