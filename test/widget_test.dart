// ignore: unused_import
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:no_limits_hub/main.dart';

void main() {
  testWidgets('Launcher screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NoLimitsHub());

    // Verify that launcher screen is shown
    expect(find.text('No Limits Hub'), findsOneWidget);
    expect(find.text('Быстрый доступ'), findsOneWidget);
  });
}