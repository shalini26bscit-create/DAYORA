import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/utils/input_sanitizer.dart';

void main() {
  test('cleanText trims whitespace and removes control characters', () {
    expect(InputSanitizer.cleanText('  hello\x00world  '), 'helloworld');
  });

  test('cleanText caps string length', () {
    final longText = 'a' * 150;
    expect(InputSanitizer.cleanText(longText, maxLength: 50).length, 50);
  });

  test('isValidIdentifier checks minimum safe length', () {
    expect(InputSanitizer.isValidIdentifier('ab'), isFalse);
    expect(InputSanitizer.isValidIdentifier('citizen@dayora.gov'), isTrue);
  });
}
