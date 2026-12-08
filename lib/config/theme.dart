import 'package:flutter/material.dart';

class NaseehaTheme {
  static const _green = Color(0xFF14532D);
  static const _cream = Color(0xFFFDF6E3);
  static const _navy = Color(0xFF1E293B);
  static const _white = Color(0xFFFFFFFF);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _green,
      primary: _green,
      secondary: _navy,
      surface: _cream,
      onSurface: _navy,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: _cream,
    appBarTheme: const AppBarTheme(
      backgroundColor: _cream,
      foregroundColor: _navy,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: _white,
      elevation: 1.5,
      shadowColor: _navy.withValues(alpha: 0.07),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      margin: EdgeInsets.zero,
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE9E4D7),
      space: 1,
      thickness: 1,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: _white,
      indicatorColor: _green.withValues(alpha: 0.1),
      labelTextStyle: WidgetStatePropertyAll(
        const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    ),
    textTheme: ThemeData.light().textTheme.apply(
      bodyColor: _navy,
      displayColor: _navy,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6CC3A5),
      primary: const Color(0xFF7EC9A0),
      secondary: const Color(0xFF8CBCCB),
      surface: const Color(0xFF1E293B),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF111827),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF111827),
      foregroundColor: Color(0xFFF8FAFC),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF1E293B),
      elevation: 1.5,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      margin: EdgeInsets.zero,
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFF334155),
      space: 1,
      thickness: 1,
    ),
    textTheme: ThemeData.dark().textTheme.apply(
      bodyColor: const Color(0xFFE2E8F0),
      displayColor: const Color(0xFFF8FAFC),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
  );
}
