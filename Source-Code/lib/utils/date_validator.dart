abstract final class DateValidator {
  static final RegExp _isoPattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Parses a YYYY-MM-DD string into a [DateTime], returning null if invalid.
  static DateTime? parseIsoDate(String input) {
    final trimmed = input.trim();
    final match = _isoPattern.firstMatch(trimmed);
    if (match == null) return null;

    final year = int.tryParse(match.group(1)!);
    final month = int.tryParse(match.group(2)!);
    final day = int.tryParse(match.group(3)!);
    if (year == null || month == null || day == null) return null;
    if (month < 1 || month > 12 || day < 1 || day > 31) return null;

    final date = DateTime(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      return null;
    }
    return date;
  }

  /// Validates a date range and returns a helpful error message, or null if valid.
  static String? validateRange({
    required DateTime? startDate,
    required DateTime? endDate,
  }) {
    if (startDate == null && endDate == null) {
      return 'Please select both a valid starting date and ending date (YYYY-MM-DD).';
    }
    if (startDate == null) {
      return 'Starting date is invalid. Please use the format YYYY-MM-DD or pick from the calendar.';
    }
    if (endDate == null) {
      return 'Ending date is invalid. Please use the format YYYY-MM-DD or pick from the calendar.';
    }

    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day);
    if (end.isBefore(start)) {
      return 'Ending date cannot be before the starting date. Please choose a later ending date.';
    }
    return null;
  }
}
