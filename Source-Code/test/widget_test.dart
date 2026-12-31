import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/services/working_days_service.dart';

void main() {
  testWidgets('DAYORA shows login page and enters dashboard as guest', (WidgetTester tester) async {
    await tester.pumpWidget(const DayoraApp());
    expect(find.text('DAYORA'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Start Calculating'), findsOneWidget);

    await tester.tap(find.text('Start Calculating'));
    await tester.pumpAndSettle();

    expect(find.text('Working Day Calculator'), findsOneWidget);
    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('Calculation Result'), findsOneWidget);
  });

  test('WorkingDaysService excludes weekends properly', () {
    // 2026-12-07 (Mon) to 2026-12-13 (Sun) => 5 working days, 2 weekend days
    final result = WorkingDaysService.calculate(
      startDate: DateTime(2026, 12, 7),
      endDate: DateTime(2026, 12, 13),
      includeStartDate: true,
      excludeWeekends: true,
      excludeHolidays: false,
    );
    expect(result.totalDays, 7);
    expect(result.weekendDays, 2);
    expect(result.workingDays, 5);
  });
}
