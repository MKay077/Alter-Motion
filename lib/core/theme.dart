import 'package:flutter/material.dart';

/// Alter Motion default palette (Theme Studio will edit these in a later phase).
class AlterPalette {
  final Color background, panel, raised, accent, text;
  const AlterPalette({
    required this.background,
    required this.panel,
    required this.raised,
    required this.accent,
    required this.text,
  });

  static const defaults = AlterPalette(
    background: Color(0xFF101116),
    panel: Color(0xFF20232C),
    raised: Color(0xFF303541),
    accent: Color(0xFF8175F5),
    text: Color(0xFFE8E7F0),
  );

  ThemeData build() {
    final scheme = ColorScheme.dark(
      primary: accent,
      onPrimary: Colors.white,
      surface: panel,
      onSurface: text,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(backgroundColor: background, foregroundColor: text, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: raised,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
      chipTheme: ChipThemeData(selectedColor: accent, backgroundColor: raised, labelStyle: TextStyle(color: text)),
      textTheme: ThemeData.dark().textTheme.apply(bodyColor: text, displayColor: text),
    );
  }
}
