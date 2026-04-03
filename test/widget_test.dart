import 'package:flutter_test/flutter_test.dart';

import 'package:campus_navigation_app/main.dart';

void main() {
  testWidgets('App loads with home title', (WidgetTester tester) async {
    await tester.pumpWidget(const CampusNavigationApp());
    await tester.pumpAndSettle();

    expect(find.text('Campus Navigation'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
  });
}
