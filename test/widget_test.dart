// CR-04: smoke test for the first screen shown to a signed-out user.
// It renders WelcomePage directly, so Firebase is not needed.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ulingo/screens/welcome_page.dart';

void main() {
  testWidgets('WelcomePage renders its title', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomePage()));

    // The title is a RichText with one coloured span per letter.
    expect(
      find.text('Welcome to\nU-LINGO!', findRichText: true),
      findsOneWidget,
    );
  });
}
