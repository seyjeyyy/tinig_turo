import 'package:flutter_test/flutter_test.dart';
import 'package:tinig_turo/main.dart';

void main() {
  testWidgets('App renders main shell with bottom navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TinigTuroApp());
    await tester.pumpAndSettle();

    // Verify the bottom navigation tabs are displayed
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Record'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Awards'), findsOneWidget);

    // Verify the top header shows user info
    expect(find.text('Little Reader'), findsOneWidget);
    expect(find.text('1250 pts'), findsOneWidget);
  });
}