import 'package:flutter_test/flutter_test.dart';

import 'package:flipkart_co/main.dart';

void main() {
  testWidgets('App loads and shows Flipkart branding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FlipkartApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('Flipkart'), findsOneWidget);
  });
}
