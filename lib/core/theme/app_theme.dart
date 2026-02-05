import "package:flutter/material.dart";

class AppTheme {
  static ThemeData light() {
    const seed = Color(0xFF0F766E);
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed),
      scaffoldBackgroundColor: const Color(0xFFF7F3EE),
    );
  }
}
