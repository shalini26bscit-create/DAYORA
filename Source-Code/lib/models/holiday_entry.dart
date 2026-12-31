class HolidayEntry {
  const HolidayEntry({
    required this.monthDay,
    required this.name,
  });

  /// Format: MM-DD
  final String monthDay;
  final String name;
}

abstract final class RegionalHolidays {
  static const Map<String, List<HolidayEntry>> byRegion = {
    'National (India)': [
      HolidayEntry(monthDay: '01-01', name: "New Year's Day"),
      HolidayEntry(monthDay: '01-26', name: 'Republic Day'),
      HolidayEntry(monthDay: '05-01', name: 'Labour Day'),
      HolidayEntry(monthDay: '08-15', name: 'Independence Day'),
      HolidayEntry(monthDay: '10-02', name: 'Gandhi Jayanti'),
      HolidayEntry(monthDay: '12-25', name: 'Christmas Day'),
    ],
    'Tamil Nadu': [
      HolidayEntry(monthDay: '01-14', name: 'Pongal'),
      HolidayEntry(monthDay: '01-26', name: 'Republic Day'),
      HolidayEntry(monthDay: '04-14', name: 'Tamil New Year'),
      HolidayEntry(monthDay: '05-01', name: 'May Day'),
      HolidayEntry(monthDay: '08-15', name: 'Independence Day'),
      HolidayEntry(monthDay: '10-02', name: 'Gandhi Jayanti'),
    ],
    'Maharashtra': [
      HolidayEntry(monthDay: '01-26', name: 'Republic Day'),
      HolidayEntry(monthDay: '02-19', name: 'Chhatrapati Shivaji Maharaj Jayanti'),
      HolidayEntry(monthDay: '05-01', name: 'Maharashtra Day'),
      HolidayEntry(monthDay: '08-15', name: 'Independence Day'),
      HolidayEntry(monthDay: '10-02', name: 'Gandhi Jayanti'),
      HolidayEntry(monthDay: '12-25', name: 'Christmas Day'),
    ],
    'Karnataka': [
      HolidayEntry(monthDay: '01-14', name: 'Makara Sankranti'),
      HolidayEntry(monthDay: '01-26', name: 'Republic Day'),
      HolidayEntry(monthDay: '05-01', name: 'Labour Day'),
      HolidayEntry(monthDay: '08-15', name: 'Independence Day'),
      HolidayEntry(monthDay: '11-01', name: 'Kannada Rajyotsava'),
      HolidayEntry(monthDay: '12-25', name: 'Christmas Day'),
    ],
  };
}
