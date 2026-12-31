import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/services/report_export_service.dart';
import 'package:rainwater_calculator/services/working_days_service.dart';

void main() {
  test('calculates standard working days excluding weekends', () {
    final record = WorkingDaysService.calculate(
      startDate: DateTime(2026, 12, 7), // Mon
      endDate: DateTime(2026, 12, 13), // Sun
      includeStartDate: true,
      excludeWeekends: true,
      excludeHolidays: false,
    );
    expect(record.totalDays, 7);
    expect(record.weekendDays, 2);
    expect(record.holidayDays, 0);
    expect(record.workingDays, 5);
    expect(record.totalExcludedDays, 2);
  });

  test('supports custom configured weekend days', () {
    // 2026-12-07 (Mon) to 2026-12-13 (Sun) with Fri+Sat weekend
    final record = WorkingDaysService.calculate(
      startDate: DateTime(2026, 12, 7),
      endDate: DateTime(2026, 12, 13),
      includeStartDate: true,
      excludeWeekends: true,
      excludeHolidays: false,
      customWeekendDays: {DateTime.friday, DateTime.saturday},
    );
    expect(record.weekendDays, 2);
    expect(record.workingDays, 5);
  });

  test('excludes public holidays and records details', () {
    final record = WorkingDaysService.calculate(
      startDate: DateTime(2026, 12, 24),
      endDate: DateTime(2026, 12, 26),
      includeStartDate: true,
      excludeWeekends: true,
      excludeHolidays: true,
    );
    expect(record.holidayDays, 1);
    expect(record.excludedHolidayDetails, contains('25 Dec 2026 – Christmas Day'));
  });

  test('builds a neat printable report containing key totals', () {
    final record = WorkingDaysService.calculate(
      startDate: DateTime(2026, 12, 24),
      endDate: DateTime(2026, 12, 26),
      includeStartDate: true,
      excludeWeekends: true,
      excludeHolidays: true,
    );
    final report = ReportExportService.buildPrintableReport(record);
    expect(report, contains('DAYORA — Official Working Days Report'));
    expect(report, contains('Total Working Days  : ${record.workingDays}'));
    expect(report, contains('Christmas Day'));
  });
}
