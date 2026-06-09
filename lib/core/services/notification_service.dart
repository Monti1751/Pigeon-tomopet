import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';
import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _notifications.initialize(settings);
    await _createNotificationChannels();
  }

  Future<void> _createNotificationChannels() async {
    const AndroidNotificationChannel hungerChannel = AndroidNotificationChannel(
      'hunger_channel',
      'Hunger Alerts',
      description: 'Notifications for low hunger stat',
      importance: Importance.high,
      enableLights: true,
      enableVibration: true,
    );

    const AndroidNotificationChannel happinessChannel = AndroidNotificationChannel(
      'happiness_channel',
      'Happiness Alerts',
      description: 'Notifications for low happiness stat',
      importance: Importance.high,
      enableLights: true,
      enableVibration: true,
    );

    const AndroidNotificationChannel energyChannel = AndroidNotificationChannel(
      'energy_channel',
      'Energy Alerts',
      description: 'Notifications for low energy stat',
      importance: Importance.high,
      enableLights: true,
      enableVibration: true,
    );

    final androidImplementation = _notifications.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidImplementation?.createNotificationChannel(hungerChannel);
    await androidImplementation?.createNotificationChannel(happinessChannel);
    await androidImplementation?.createNotificationChannel(energyChannel);
  }

  Future<void> _showNotification({
    required String title,
    required String body,
    required String channelId,
  }) async {
    final AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      channelId,
      _getChannelName(channelId),
      importance: Importance.max,
      priority: Priority.high,
    );
    final NotificationDetails details = NotificationDetails(android: androidDetails);
    await _notifications.show(
      channelId.hashCode,
      title,
      body,
      details,
    );
  }

  String _getChannelName(String channelId) {
    switch (channelId) {
      case 'hunger_channel':
        return 'Hunger Alerts';
      case 'happiness_channel':
        return 'Happiness Alerts';
      case 'energy_channel':
        return 'Energy Alerts';
      default:
        return 'Alerts';
    }
  }

  Future<void> checkAndNotify(PetEntity pet) async {
    const hungerTitle = 'Your pet is hungry!';
    const hungerBody = 'Feed your pigeon before it gets too hungry.';
    const sadTitle = 'Your pet is sad!';
    const sadBody = 'Play with your pigeon to cheer it up.';
    const tiredTitle = 'Your pet is tired!';
    const tiredBody = 'Let your pigeon rest for a while.';

    if (pet.hunger <= AppConstants.notificationThreshold) {
      await _showNotification(
        title: hungerTitle,
        body: hungerBody,
        channelId: 'hunger_channel',
      );
    }
    if (pet.happiness <= AppConstants.notificationThreshold) {
      await _showNotification(
        title: sadTitle,
        body: sadBody,
        channelId: 'happiness_channel',
      );
    }
    if (pet.energy <= AppConstants.notificationThreshold) {
      await _showNotification(
        title: tiredTitle,
        body: tiredBody,
        channelId: 'energy_channel',
      );
    }
  }
}