import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFFAF7F2),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF245C46),
        brightness: Brightness.light,
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF141715),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF38BC8E),
        brightness: Brightness.dark,
      ),
    );
  }
}
