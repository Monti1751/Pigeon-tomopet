import 'package:flutter/material.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';

class AppConstants {
  static const int maxStatValue = 100;
  static const int minStatValue = 0;
  static const int statDegradationIntervalSeconds = 60;
  static const int notificationThreshold = 20;
  static const int workManagerUniqueName = 123456;
  static const String databaseName = 'tamagotchi.db';
  static const String petTableName = 'pet_stats';
  static const String settingsTableName = 'app_settings';
  static const String lastInteractionKey = 'last_interaction';
  static const String secureStorageFirstRunKey = 'first_run_complete';
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}