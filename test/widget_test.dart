import 'package:chicken_fila_city_stars/chicken_fil_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the Chicken Fila City Stars splash page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ChickenFilaApp());

    expect(find.text('سيتي ستارز'), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(2));
  });
}
