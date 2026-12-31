import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color _charcoal = Color(0xFF1A1D21);
  static const Color _slate = Color(0xFF5A616A);
  static const Color _pastelBg = Color(0xFFF5F6F7);
  static const Color _pastelSurface = Color(0xFFECEEF0);
  static const Color _border = Color(0xFFDDE0E4);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: _charcoal,
          onPrimary: Colors.white,
          primaryContainer: _pastelSurface,
          onPrimaryContainer: _charcoal,
          secondary: _slate,
          onSecondary: Colors.white,
          secondaryContainer: Color(0xFFE5E7EA),
          onSecondaryContainer: _charcoal,
          surface: Colors.white,
          onSurface: _charcoal,
          onSurfaceVariant: Color(0xFF636A73),
          outline: Color(0xFFBDC2C9),
          outlineVariant: _border,
        ),
        scaffoldBackgroundColor: _pastelBg,
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
            side: BorderSide(color: _border),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFAFBFB),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _charcoal, width: 1.5),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _charcoal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: _charcoal,
            side: const BorderSide(color: _border),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: _pastelBg,
          foregroundColor: _charcoal,
          elevation: 0,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE8EAED),
          onPrimary: _charcoal,
          primaryContainer: Color(0xFF282C32),
          onPrimaryContainer: Color(0xFFE8EAED),
          secondary: Color(0xFF9AA1AA),
          onSecondary: _charcoal,
          secondaryContainer: Color(0xFF23272D),
          onSecondaryContainer: Color(0xFFE8EAED),
          surface: Color(0xFF1A1D21),
          onSurface: Color(0xFFE8EAED),
          onSurfaceVariant: Color(0xFF9AA1AA),
          outline: Color(0xFF3E444C),
          outlineVariant: Color(0xFF2C3138),
        ),
        scaffoldBackgroundColor: const Color(0xFF111316),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF1A1D21),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
            side: BorderSide(color: Color(0xFF2C3138)),
          ),
        ),
      );
}
