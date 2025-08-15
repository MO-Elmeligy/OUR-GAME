// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rpg_game/main.dart';

void main() {
  testWidgets('RPG Game smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    //await tester.pumpWidget(const MyGameApp());
    runApp(GameWidget(game: CharacterSelectGame()));

    // Verify that our app shows the "Tap to Start" text.
    expect(find.text('Tap to Start'), findsOneWidget);

    // Tap the screen to navigate to character selection.
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    // Verify that we're on the character selection screen.
    expect(find.text('Select Your Character'), findsOneWidget);
  });
}
