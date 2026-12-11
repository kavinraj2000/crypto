// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:crypto/app/app.dart';

void main() {
  testWidgets('App renders the CoinScope navigation shell', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('CoinScope'), findsOneWidget);
    expect(find.text('Market'), findsOneWidget);
    expect(find.text('Statistics'), findsOneWidget);
    expect(find.text('Watchlist'), findsOneWidget);
  });
}
