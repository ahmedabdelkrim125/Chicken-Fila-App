import 'package:flutter/material.dart';

import '../../../core/const/app_images.dart';
import '../../../core/utils/responsive_extension.dart';
import '../models/order_receipt.dart';
import 'receipt_ink.dart';
import 'receipt_painters.dart';

class ReceiptPaper extends StatelessWidget {
  final OrderReceipt receipt;
  final bool arabic;

  const ReceiptPaper({super.key, required this.receipt, required this.arabic});

  Widget _dash() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.w),
      child: SizedBox(
        height: 1,
        width: double.infinity,
        child: const CustomPaint(painter: ReceiptDashPainter()),
      ),
    );
  }

  Widget _pair(String label, String value, {bool bold = false, double? size}) {
    final fontSize = size ?? 12.sp;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: ReceiptInk.mono(
                fontSize,
                bold: bold,
                color: bold ? ReceiptInk.ink : ReceiptInk.faded,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: ReceiptInk.mono(fontSize, bold: bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currency = arabic ? 'ج.م' : 'EGP';

    return PhysicalShape(
      clipper: ReceiptEdgeClipper(tooth: 7.w),
      color: ReceiptInk.paper,
      elevation: 6,
      shadowColor: Colors.black54,
      child: Padding(
        padding: EdgeInsets.fromLTRB(22.w, 26.w, 22.w, 36.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: Image.asset(AppImages.logo, height: 58.w)),
            SizedBox(height: 6.w),
            Center(
              child: Text(
                'CHICKEN FILA',
                style: ReceiptInk.mono(13.sp, bold: true),
              ),
            ),
            _dash(),
            for (final line in receipt.lines) ...[
              _pair(
                '${line.quantity} x ${line.name}',
                '${line.total} $currency',
                bold: true,
              ),
              if (line.options.isNotEmpty)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    line.options,
                    style: ReceiptInk.mono(11.sp, color: ReceiptInk.faded),
                  ),
                ),
              SizedBox(height: 4.w),
            ],
            _dash(),
            _pair(
              arabic ? 'الإجمالي' : 'TOTAL',
              '${receipt.total} $currency',
              bold: true,
              size: 17.sp,
            ),
            _pair(arabic ? 'الدفع' : 'Payment', receipt.payment),
            _dash(),
            _pair(arabic ? 'رقم الطلب' : 'Order', receipt.id),
            _pair(arabic ? 'العميل' : 'Customer', receipt.customer),
            _pair(arabic ? 'الموبايل' : 'Phone', receipt.phone),
            _pair(arabic ? 'التوصيل' : 'To', receipt.destination),
            _pair(arabic ? 'التاريخ' : 'Date', receipt.formattedDate),
            SizedBox(height: 18.w),
            Center(
              child: SizedBox(
                height: 44.w,
                width: 190.w,
                child: CustomPaint(
                  painter: ReceiptBarcodePainter(seed: receipt.id),
                ),
              ),
            ),
            SizedBox(height: 4.w),
            Center(
              child: Text(
                receipt.id,
                style: ReceiptInk.mono(10.sp, color: ReceiptInk.faded),
              ),
            ),
            SizedBox(height: 12.w),
            Center(
              child: Text(
                arabic
                    ? 'طلب تجريبي، مش بيتبعت للمطعم'
                    : 'DEMO ORDER, NOT SENT TO RESTAURANT',
                textAlign: TextAlign.center,
                style: ReceiptInk.mono(10.sp, color: ReceiptInk.faded),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
