import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _green = Color(0xFF176B4D);
  static const _red = Color(0xFFC43D3D);
  static const _gold = Color(0xFFD8A643);

  static ThemeData get light => _theme(
    brightness: Brightness.light,
    seed: _green,
    background: const Color(0xFFF9F7F1),
  );

  static ThemeData get dark => _theme(
    brightness: Brightness.dark,
    seed: const Color(0xFF5EB991),
    background: const Color(0xFF171D19),
  );

  static ThemeData _theme({
    required Brightness brightness,
    required Color seed,
    required Color background,
  }) {
    final colors = ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
        .copyWith(
          secondary: _gold,
          onSecondary: const Color(0xFF211600),
          error: _red,
          onError: Colors.white,
          surface: background,
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        contentPadding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
