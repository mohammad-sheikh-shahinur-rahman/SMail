import 'dart:typed_data';
import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'home_widget_service.dart';

/// Shows local notifications when new mail arrives.
class NotificationService {
  static final NotificationService instance = NotificationService._();
  NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  /// Updated from app settings so notifications can be muted.
  bool soundEnabled = true;
  bool vibrationEnabled = true;

  Future<void> initialize() async {
    if (_initialized) return;

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      ),
    );
    await _plugin.initialize(settings);
    // Android 13+ requires a runtime permission prompt.
    await _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
    _initialized = true;
  }

  Future<void> showNewEmailNotification({
    required String from,
    required String subject,
    int id = 0,
  }) async {
    if (!_initialized) return;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'new_mail',
        'New Mail',
        channelDescription: 'Notifications for newly received emails',
        importance: Importance.high,
        priority: Priority.high,
        playSound: soundEnabled,
        vibrationPattern: vibrationEnabled ? Int64List.fromList([0, 250, 150, 250]) : Int64List(0),
      ),
      iOS: DarwinNotificationDetails(
        presentSound: soundEnabled,
      ),
    );

    await _plugin.show(
      id,
      'New email from $from',
      subject,
      details,
    );
  }

  /// Updates the launcher icon badge (Android/iOS) and Home Screen Widget.
  Future<void> setBadge(int count) async {
    try {
      await HomeWidgetService.instance.updateUnreadCount(count);
      if (!await AppBadgePlus.isSupported()) return;
      // updateBadge(0) clears the badge on supported platforms.
      await AppBadgePlus.updateBadge(count);
    } catch (e) {
      // Badges are best-effort; ignore platform errors.
      print('Badge update error: $e');
    }
  }

  Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }
}
