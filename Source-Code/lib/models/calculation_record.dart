class CalculationRecord {
  const CalculationRecord({
    required this.startDate,
    required this.endDate,
    required this.includeStartDate,
    required this.excludeWeekends,
    required this.excludeHolidays,
    required this.totalDays,
    required this.workingDays,
    required this.weekendDays,
    required this.holidayDays,
    required this.createdAt,
    this.excludedHolidayDetails = const [],
  });

  final DateTime startDate;
  final DateTime endDate;
  final bool includeStartDate;
  final bool excludeWeekends;
  final bool excludeHolidays;
  final int totalDays;
  final int workingDays;
  final int weekendDays;
  final int holidayDays;
  final DateTime createdAt;
  final List<String> excludedHolidayDetails;

  int get totalExcludedDays => weekendDays + holidayDays;
}
