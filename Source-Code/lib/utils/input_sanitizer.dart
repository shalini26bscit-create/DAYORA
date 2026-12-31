abstract final class InputSanitizer {
  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');

  /// Trims whitespace, removes control characters, and caps maximum length.
  static String cleanText(String input, {int maxLength = 100}) {
    final cleaned = input.replaceAll(_controlChars, '').trim();
    if (cleaned.length <= maxLength) return cleaned;
    return cleaned.substring(0, maxLength);
  }

  /// Validates that an identifier/email has a safe non-empty format.
  static bool isValidIdentifier(String input) {
    final cleaned = cleanText(input, maxLength: 120);
    return cleaned.isNotEmpty && cleaned.length >= 3;
  }
}
