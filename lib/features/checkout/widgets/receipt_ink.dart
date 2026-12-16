import 'package:flutter/material.dart';

class ReceiptInk {
  ReceiptInk._();

  static const Color paper = Color(0xFFFAFAF7);
  static const Color ink = Color(0xFF222222);
  static const Color faded = Color(0xFF8A8A85);
  static const Color body = Color(0xFF2B2B2B);
  static const Color panel = Color(0xFF1B1B1B);

  static TextStyle mono(double size, {Color color = ink, bool bold = false}) {
    return TextStyle(
      fontFamily: 'monospace',
      fontFamilyFallback: const ['Tajawal'],
      fontSize: size,
      color: color,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
      height: 1.5,
    );
  }
}
