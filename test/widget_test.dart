// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_3_activity_flutter/main.dart';

void main() {
  testWidgets('Reveal Image App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RevealImageApp());

    // Verify that the image is not visible initially.
    expect(find.byType(Image), findsNothing);

    // Tap the 'Show Image' button and trigger a frame.
    await tester.tap(find.text('Show Image'));
    await tester.pump();

    // Verify that the image is now visible.
    expect(find.byType(Image), findsOneWidget);
  });
}
