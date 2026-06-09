import 'package:equatable/equatable.dart';
import 'package:pigeon_tomopet/core/constants/color_palette.dart';

class SettingsEntity extends Equatable {
  final ThemeType themeType;
  final ColorBlindMode colorBlindMode;
  final bool isDarkMode;

  const SettingsEntity({
    this.themeType = ThemeType.pastel,
    this.colorBlindMode = ColorBlindMode.none,
    this.isDarkMode = false,
  });

  SettingsEntity copyWith({
    ThemeType? themeType,
    ColorBlindMode? colorBlindMode,
    bool? isDarkMode,
  }) {
    return SettingsEntity(
      themeType: themeType ?? this.themeType,
      colorBlindMode: colorBlindMode ?? this.colorBlindMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  @override
  List<Object?> get props => [themeType, colorBlindMode, isDarkMode];
}