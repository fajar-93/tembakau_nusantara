import 'package:flutter_test/flutter_test.dart';
import 'package:tembakau_nusantara/main.dart';

void main() {
  testWidgets('App initialization smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TembakauApp());

    // Verify that the title of the home page is displayed.
    expect(find.text('BakoHub'), findsOneWidget);
  });
}
