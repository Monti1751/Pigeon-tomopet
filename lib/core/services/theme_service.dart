import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pigeon_tomopet/core/constants/color_palette.dart';

class ThemeState {
  final ThemeType themeType;
  final ColorBlindMode colorBlindMode;
  final bool isDarkMode;

  const ThemeState({
    this.themeType = ThemeType.pastel,
    this.colorBlindMode = ColorBlindMode.none,
    this.isDarkMode = false,
  });

  ThemeState copyWith({
    ThemeType? themeType,
    ColorBlindMode? colorBlindMode,
    bool? isDarkMode,
  }) {
    return ThemeState(
      themeType: themeType ?? this.themeType,
      colorBlindMode: colorBlindMode ?? this.colorBlindMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}

class ThemeCubit extends Cubit<ThemeState> {
  final ThemeService _themeService;

  ThemeCubit(this._themeService) : super(const ThemeState()) {
    _loadSavedSettings();
  }

  Future<void> _loadSavedSettings() async {
    final savedTheme = await _themeService.getSavedTheme();
    final savedColorBlind = await _themeService.getSavedColorBlindMode();
    final savedDarkMode = await _themeService.getSavedDarkMode();
    emit(state.copyWith(
      themeType: savedTheme,
      colorBlindMode: savedColorBlind,
      isDarkMode: savedDarkMode,
    ));
  }

  Future<void> setTheme(ThemeType type) async {
    await _themeService.saveTheme(type);
    emit(state.copyWith(themeType: type));
  }

  Future<void> setColorBlindMode(ColorBlindMode mode) async {
    await _themeService.saveColorBlindMode(mode);
    emit(state.copyWith(colorBlindMode: mode));
  }

  Future<void> setDarkMode(bool isDark) async {
    await _themeService.saveDarkMode(isDark);
    emit(state.copyWith(isDarkMode: isDark));
  }
}

class ThemeService {
  static const _themeKey = 'theme_type';
  static const _colorBlindKey = 'color_blind_mode';
  static const _darkModeKey = 'is_dark_mode';
  
  final FlutterSecureStorage _secureStorage;

  ThemeService(this._secureStorage);

  Future<ThemeType> getSavedTheme() async {
    final value = await _secureStorage.read(key: _themeKey);
    return ThemeType.values.firstWhere(
      (e) => e.toString() == 'ThemeType.$value',
      orElse: () => ThemeType.pastel,
    );
  }

  Future<void> saveTheme(ThemeType type) async {
    await _secureStorage.write(key: _themeKey, value: type.name);
  }

  Future<ColorBlindMode> getSavedColorBlindMode() async {
    final value = await _secureStorage.read(key: _colorBlindKey);
    return ColorBlindMode.values.firstWhere(
      (e) => e.toString() == 'ColorBlindMode.$value',
      orElse: () => ColorBlindMode.none,
    );
  }

  Future<void> saveColorBlindMode(ColorBlindMode mode) async {
    await _secureStorage.write(key: _colorBlindKey, value: mode.name);
  }

  Future<bool> getSavedDarkMode() async {
    final value = await _secureStorage.read(key: _darkModeKey);
    return value == 'true';
  }

  Future<void> saveDarkMode(bool isDark) async {
    await _secureStorage.write(key: _darkModeKey, value: isDark.toString());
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