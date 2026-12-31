import '../models/calculation_record.dart';

class WorkingDaysService {
  static final Map<String, String> defaultHolidays = {
    '01-01': "New Year's Day",
    '01-26': 'Republic Day',
    '05-01': 'Labour Day',
    '08-15': 'Independence Day',
    '10-02': 'Gandhi Jayanti',
    '12-25': 'Christmas Day',
  };

  static String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${months[date.month - 1]} ${date.year}';
  }

  static String _monthDayKey(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$month-$day';
  }

  static CalculationRecord calculate({
    required DateTime startDate,
    required DateTime endDate,
    required bool includeStartDate,
    required bool excludeWeekends,
    required bool excludeHolidays,
    Set<int> customWeekendDays = const {DateTime.saturday, DateTime.sunday},
  }) {
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day);

    final first = start.isBefore(end) || start.isAtSameMomentAs(end) ? start : end;
    final last = start.isBefore(end) || start.isAtSameMomentAs(end) ? end : start;

    var current = includeStartDate ? first : first.add(const Duration(days: 1));
    var totalDays = 0;
    var weekendDays = 0;
    var holidayDays = 0;
    var workingDays = 0;
    final excludedHolidayDetails = <String>[];

    while (!current.isAfter(last)) {
      totalDays++;
      final key = _monthDayKey(current);
      final isWeekend = customWeekendDays.contains(current.weekday);
      final holidayName = defaultHolidays[key];

      if (excludeWeekends && isWeekend) {
        weekendDays++;
      } else if (excludeHolidays && holidayName != null) {
        holidayDays++;
        excludedHolidayDetails.add('${formatDate(current)} – $holidayName');
      } else {
        workingDays++;
      }
      current = current.add(const Duration(days: 1));
    }

    return CalculationRecord(
      startDate: first,
      endDate: last,
      includeStartDate: includeStartDate,
      excludeWeekends: excludeWeekends,
      excludeHolidays: excludeHolidays,
      totalDays: totalDays,
      workingDays: workingDays,
      weekendDays: weekendDays,
      holidayDays: holidayDays,
      createdAt: DateTime.now(),
      excludedHolidayDetails: excludedHolidayDetails,
    );
  }
}
