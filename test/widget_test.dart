// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:snake_flutter/screens/menu_page.dart';

void main() {
  testWidgets('Snake Game menu displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MenuPage(),
      ),
    );

    expect(find.text('SNAKE\nGAME'), findsOneWidget);

    expect(find.text('PLAY'), findsOneWidget);
    expect(find.text('DIFFICULTY'), findsOneWidget);

    expect(find.text('SELECTED: NORMAL'), findsOneWidget);
  });
}