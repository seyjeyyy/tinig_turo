import 'package:flutter_test/flutter_test.dart';
import 'package:tinig_turo/main.dart';

void main() {
  testWidgets('App renders dashboard screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TinigTuroApp());

    // Verify the welcome message is displayed
    expect(find.text('Welcome back,\nLittle Reader!'), findsOneWidget);
    expect(find.text('Start Today\'s Quest'), findsOneWidget);
  });
}