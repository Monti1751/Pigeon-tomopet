import 'package:flutter/material.dart';

enum ThemeType { pastel, earth, vibrant }

enum ColorBlindMode { none, protanopia, deuteranopia, tritanopia }

class ColorPalette {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color text;
  final Color error;

  const ColorPalette({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.text,
    required this.error,
  });
}

class CozyTheme {
  static const ColorPalette pastel = ColorPalette(
    primary: Color(0xFFA8E6CF),
    secondary: Color(0xFFFFAAA5),
    background: Color(0xFFFFF9F0),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF4E342E),
    error: Color(0xFFE57373),
  );

  static const ColorPalette earth = ColorPalette(
    primary: Color(0xFF8D99AE),
    secondary: Color(0xFFB7B7A4),
    background: Color(0xFFF5F5DC),
    surface: Color(0xFFEAE2B7),
    text: Color(0xFF4E342E),
    error: Color(0xFFBC6C2E),
  );

  static const ColorPalette vibrant = ColorPalette(
    primary: Color(0xFF7393B3),
    secondary: Color(0xFF6B5B93),
    background: Color(0xFFF0F0F0),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF2C3E50),
    error: Color(0xFFE74C3C),
  );

  static ColorPalette getPalette(ThemeType type) {
    switch (type) {
      case ThemeType.pastel:
        return pastel;
      case ThemeType.earth:
        return earth;
      case ThemeType.vibrant:
        return vibrant;
    }
  }
}

ColorFilter getColorFilter(ColorBlindMode mode) {
  switch (mode) {
    case ColorBlindMode.protanopia:
      return const ColorFilter.matrix(<double>[
        0.567, 0.433, 0, 0, 0,
        0.558, 0.442, 0, 0, 0,
        0, 0.242, 0.758, 0, 0,
        0, 0, 0, 1, 0,
      ]);
    case ColorBlindMode.deuteranopia:
      return const ColorFilter.matrix(<double>[
        0.625, 0.375, 0, 0, 0,
        0.7, 0.3, 0, 0, 0,
        0, 0.3, 0.7, 0, 0,
        0, 0, 0, 1, 0,
      ]);
    case ColorBlindMode.tritanopia:
      return const ColorFilter.matrix(<double>[
        0.95, 0.05, 0, 0, 0,
        0, 0.735, 0.265, 0, 0,
        0, 0.045, 0.955, 0, 0,
        0, 0, 0, 1, 0,
      ]);
    case ColorBlindMode.none:
    default:
      return const ColorFilter.matrix(<double>[
        1, 0, 0, 0, 0,
        0, 1, 0, 0, 0,
        0, 0, 1, 0, 0,
        0, 0, 0, 1, 0,
      ]);
  }
}