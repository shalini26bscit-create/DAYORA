import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/utils/date_validator.dart';

void main() {
  test('parseIsoDate accepts valid YYYY-MM-DD and rejects invalid formats', () {
    expect(DateValidator.parseIsoDate('2026-12-31'), DateTime(2026, 12, 31));
    expect(DateValidator.parseIsoDate('2026-02-30'), isNull);
    expect(DateValidator.parseIsoDate('31-12-2026'), isNull);
  });

  test('validateRange returns error when end date is before start date', () {
    final error = DateValidator.validateRange(
      startDate: DateTime(2026, 12, 20),
      endDate: DateTime(2026, 12, 10),
    );
    expect(error, isNotNull);
    expect(error, contains('before'));
  });
}
