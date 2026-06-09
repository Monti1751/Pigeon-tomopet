import 'dart:async';
import 'package:flutter/material.dart';

class S {
  final Locale locale;

  S(this.locale);

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Pigeon',
      'feed': 'Feed',
      'play': 'Play',
      'rest': 'Rest',
      'settings': 'Settings',
      'theme': 'Theme',
      'darkMode': 'Dark Mode',
      'colorBlindMode': 'Color Blind Mode',
      'pastel': 'Pastel',
      'earth': 'Earth',
      'vibrant': 'Vibrant',
      'none': 'None',
      'protanopia': 'Protanopia',
      'deuteranopia': 'Deuteranopia',
      'tritanopia': 'Tritanopia',
      'hunger': 'Hunger',
      'happiness': 'Happiness',
      'energy': 'Energy',
      'hungryNotification': 'Your pet is hungry!',
      'sadNotification': 'Your pet is sad!',
      'tiredNotification': 'Your pet is tired!',
    },
    'es': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Paloma',
      'feed': 'Alimentar',
      'play': 'Jugar',
      'rest': 'Descansar',
      'settings': 'Ajustes',
      'theme': 'Tema',
      'darkMode': 'Modo Oscuro',
      'colorBlindMode': 'Modo Daltonismo',
      'pastel': 'Pastel',
      'earth': 'Tierra',
      'vibrant': 'Vibrante',
      'none': 'Ninguno',
      'protanopia': 'Protanopia',
      'deuteranopia': 'Deuteranopia',
      'tritanopia': 'Tritanopia',
      'hunger': 'Hambre',
      'happiness': 'Felicidad',
      'energy': 'Energía',
      'hungryNotification': '¡Tu mascota tiene hambre!',
      'sadNotification': '¡Tu mascota está triste!',
      'tiredNotification': '¡Tu mascota está cansada!',
    },
    'ca': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Colom',
      'feed': 'Menjar',
      'play': 'Jugar',
      'rest': 'Descansar',
      'settings': 'Configuració',
      'theme': 'Tema',
      'darkMode': 'Mode Fosc',
      'colorBlindMode': 'Mode Daltonisme',
      'pastel': 'Pastel',
      'earth': 'Terra',
      'vibrant': 'Vibrant',
      'none': 'Cap',
      'protanopia': 'Protanopia',
      'deuteranopia': 'Deuteranopia',
      'tritanopia': 'Tritanopia',
      'hunger': 'Fam',
      'happiness': 'Feliç',
      'energy': 'Energia',
      'hungryNotification': 'El teu animal té fam!',
      'sadNotification': 'El teu animal està trist!',
      'tiredNotification': 'El teu animal està cansat!',
    },
    'fr': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Pigeon',
      'feed': 'Nourrir',
      'play': 'Jouer',
      'rest': 'Repos',
      'settings': 'Paramètres',
      'theme': 'Thème',
      'darkMode': 'Mode Sombre',
      'colorBlindMode': 'Mode Daltonien',
      'pastel': 'Pastel',
      'earth': 'Terre',
      'vibrant': 'Vibrant',
      'none': 'Aucun',
      'protanopia': 'Protanopie',
      'deuteranopia': 'Déuteranopie',
      'tritanopia': 'Tritanopie',
      'hunger': 'Faim',
      'happiness': 'Bonheur',
      'energy': 'Énergie',
      'hungryNotification': 'Votre animal est affamé!',
      'sadNotification': 'Votre animal est triste!',
      'tiredNotification': 'Votre animal est fatigué!',
    },
    'de': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Taube',
      'feed': 'Füttern',
      'play': 'Spielen',
      'rest': 'Ruhen',
      'settings': 'Einstellungen',
      'theme': 'Thema',
      'darkMode': 'Dunkelmodus',
      'colorBlindMode': 'Farbsehschwäche',
      'pastel': 'Pastell',
      'earth': 'Erde',
      'vibrant': 'Leuchtend',
      'none': 'Keine',
      'protanopia': 'Protanopie',
      'deuteranopia': 'Deuteranopie',
      'tritanopia': 'Tritanopie',
      'hunger': 'Hunger',
      'happiness': 'Glück',
      'energy': 'Energie',
      'hungryNotification': 'Dein Haustier hat Hunger!',
      'sadNotification': 'Dein Haustier ist traurig!',
      'tiredNotification': 'Dein Haustier ist müde!',
    },
    'it': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Piccione',
      'feed': 'Nutrire',
      'play': 'Giocare',
      'rest': 'Riposo',
      'settings': 'Impostazioni',
      'theme': 'Tema',
      'darkMode': 'Modalità Scura',
      'colorBlindMode': 'Modalità Daltonico',
      'pastel': 'Pastello',
      'earth': 'Terra',
      'vibrant': 'Vibrante',
      'none': 'Nessuno',
      'protanopia': 'Protanopia',
      'deuteranopia': 'Deuteranopia',
      'tritanopia': 'Tritanopia',
      'hunger': 'Fame',
      'happiness': 'Felicità',
      'energy': 'Energia',
      'hungryNotification': 'Il tuo animaletto ha fame!',
      'sadNotification': 'Il tuo animaletto è triste!',
      'tiredNotification': 'Il tuo animaletto è stanco!',
    },
    'uk': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': 'Півень',
      'feed': 'Годувати',
      'play': 'Грати',
      'rest': 'Відпочити',
      'settings': 'Налаштування',
      'theme': 'Тема',
      'darkMode': 'Темний Режим',
      'colorBlindMode': 'Режим Кольорового Близнюка',
      'pastel': 'Пастель',
      'earth': 'Земля',
      'vibrant': 'Яскравий',
      'none': 'Жоден',
      'protanopia': 'Протанопія',
      'deuteranopia': 'Дейтеранопія',
      'tritanopia': 'Тританопія',
      'hunger': 'Голод',
      'happiness': 'Щастя',
      'energy': 'Енергія',
      'hungryNotification': 'Твій улюбленець голодний!',
      'sadNotification': 'Твій улюбленець сумний!',
      'tiredNotification': 'Твій улюбленець втомлений!',
    },
    'ar': {
      'appTitle': 'بوغان توماجاتشي',
      'petName': 'حمامة',
      'feed': 'إطعام',
      'play': 'لعب',
      'rest': 'استراحة',
      'settings': 'الإعدادات',
      'theme': 'المظهر',
      'darkMode': 'الوضع الداكن',
      'colorBlindMode': 'وضع عمى الألوان',
      'pastel': 'باستيل',
      'earth': 'أرضي',
      'vibrant': 'حيوي',
      'none': 'لا شيء',
      'protanopia': 'بروتانوبيا',
      'deuteranopia': 'ديوترانوبيا',
      'tritanopia': 'تريتانوبيا',
      'hunger': 'الجوع',
      'happiness': 'السعادة',
      'energy': 'الطاقة',
      'hungryNotification': 'حيوانك جائع!',
      'sadNotification': 'حيوانك حزين!',
      'tiredNotification': 'حيوانك متعب!',
    },
    'zh': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': '鸽子',
      'feed': '喂食',
      'play': '玩耍',
      'rest': '休息',
      'settings': '设置',
      'theme': '主题',
      'darkMode': '暗黑模式',
      'colorBlindMode': '色盲模式',
      'pastel': '柔 pastel',
      'earth': '大地',
      'vibrant': '活力',
      'none': '无',
      'protanopia': '红色盲',
      'deuteranopia': '绿色盲',
      'tritanopia': '蓝色盲',
      'hunger': '饥饿',
      'happiness': '快乐',
      'energy': '能量',
      'hungryNotification': '你的宠物饿了！',
      'sadNotification': '你的宠物很悲伤！',
      'tiredNotification': '你的宠物很疲惫！',
    },
    'ja': {
      'appTitle': 'Pigeon Tomagotchi',
      'petName': '鳩',
      'feed': 'えさをあげる',
      'play': 'あそぶ',
      'rest': 'やすむ',
      'settings': '設定',
      'theme': 'テーマ',
      'darkMode': 'ダークモード',
      'colorBlindMode': '色覚バリアフリーモード',
      'pastel': 'パステル',
      'earth': 'アース',
      'vibrant': 'バイブラント',
      'none': 'なし',
      'protanopia': 'プロタノピア',
      'deuteranopia': 'デウテラノピア',
      'tritanopia': 'トリタノピア',
      'hunger': '空腹',
      'happiness': '幸福',
      'energy': 'エネルギー',
      'hungryNotification': 'あなたのペットは空腹です！',
      'sadNotification': 'あなたのペットは悲しいです！',
      'tiredNotification': 'あなたのペットは疲れています！',
    },
  };

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('es'),
    Locale('ca'),
    Locale('fr'),
    Locale('de'),
    Locale('it'),
    Locale('uk'),
    Locale('ar'),
    Locale('zh'),
    Locale('ja'),
  ];

  String get appTitle => _localizedValues[locale.languageCode]!['appTitle']!;
  String get petName => _localizedValues[locale.languageCode]!['petName']!;
  String get feed => _localizedValues[locale.languageCode]!['feed']!;
  String get play => _localizedValues[locale.languageCode]!['play']!;
  String get rest => _localizedValues[locale.languageCode]!['rest']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get theme => _localizedValues[locale.languageCode]!['theme']!;
  String get darkMode => _localizedValues[locale.languageCode]!['darkMode']!;
  String get colorBlindMode => _localizedValues[locale.languageCode]!['colorBlindMode']!;
  String get pastel => _localizedValues[locale.languageCode]!['pastel']!;
  String get earth => _localizedValues[locale.languageCode]!['earth']!;
  String get vibrant => _localizedValues[locale.languageCode]!['vibrant']!;
  String get none => _localizedValues[locale.languageCode]!['none']!;
  String get protanopia => _localizedValues[locale.languageCode]!['protanopia']!;
  String get deuteranopia => _localizedValues[locale.languageCode]!['deuteranopia']!;
  String get tritanopia => _localizedValues[locale.languageCode]!['tritanopia']!;
  String get hunger => _localizedValues[locale.languageCode]!['hunger']!;
  String get happiness => _localizedValues[locale.languageCode]!['happiness']!;
  String get energy => _localizedValues[locale.languageCode]!['energy']!;
  String get hungryNotification => _localizedValues[locale.languageCode]!['hungryNotification']!;
  String get sadNotification => _localizedValues[locale.languageCode]!['sadNotification']!;
  String get tiredNotification => _localizedValues[locale.languageCode]!['tiredNotification']!;

  static S? of(BuildContext context) {
    return Localizations.of<S>(context, S);
  }
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return Future.value(S(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<S> old) => false;

  @override
  bool isSupported(Locale locale) {
    return S.supportedLocales.any((l) => l.languageCode == locale.languageCode);
  }
}