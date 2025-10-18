// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:music_voice_app/main.dart';

void main() {
  testWidgets('CherryApp builds without crashing', (WidgetTester tester) async {
    // Build the CherryApp widget and trigger a frame.
    await tester.pumpWidget(CherryApp());

    // Check for some basic text or UI element to ensure it rendered.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
