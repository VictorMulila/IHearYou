// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:ihearyou/main.dart';

void main() {
  testWidgets('App builds and displays home page', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(IHearYouApp());

    // Verify that the app title is displayed in the app bar.
    expect(find.text('IHearYou - Home'), findsOneWidget);

    // Verify that the listening text is displayed.
    expect(
      find.textContaining('Tap the button to start listening'),
      findsOneWidget,
    );

    // Verify that the start listening button is present.
    expect(find.text('Start Listening'), findsOneWidget);
  });
}
