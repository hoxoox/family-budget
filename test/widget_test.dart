import 'package:flutter_test/flutter_test.dart';

import 'package:family_budget/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FamilyBudgetApp());
    await tester.pumpAndSettle();

    // Verify the login screen is shown
    expect(find.text('ميزانية الأسرة'), findsOneWidget);
    expect(find.text('Family Budget'), findsOneWidget);
  });
}
