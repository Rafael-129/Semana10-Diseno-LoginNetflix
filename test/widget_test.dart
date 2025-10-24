// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:loginnetflix/main.dart';

void main() {
  testWidgets('Netflix app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NetflixApp());

    // Verify that the Netflix logo is present.
    expect(find.text('NETFLIX'), findsOneWidget);

    // Verify that the main title is present.
    expect(find.text('Películas y series\nilimitadas y mucho\nmás'), findsOneWidget);
  });
}
