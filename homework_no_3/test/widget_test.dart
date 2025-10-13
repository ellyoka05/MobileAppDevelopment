import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:homework_no_3/main.dart';

void main() {
  testWidgets('Grade calculator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GradeCalculatorApp());

    // Verify that our app has the title
    expect(find.text('Grade Calculator'), findsOneWidget);

    // Verify the calculate button exists
    expect(find.text('CALCULATE'), findsOneWidget);

    // Verify default values are 100
    expect(find.text('100'), findsWidgets);
  });

  testWidgets('Can add homework', (WidgetTester tester) async {
    await tester.pumpWidget(const GradeCalculatorApp());

    // Find and tap the add homework button
    await tester.tap(find.text('Add Homework'));
    await tester.pump();

    // Verify homework was added
    expect(find.text('Add Another (3 left)'), findsOneWidget);
  });
}
