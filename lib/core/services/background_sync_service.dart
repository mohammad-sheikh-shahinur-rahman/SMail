import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../security/secure_storage_service.dart';
import 'notification_service.dart';

const _syncTaskName = 'periodicMailSync';

/// Registers the background worker that syncs mail while the app is closed
/// (Android WorkManager; runs roughly every 15 minutes).
Future<void> registerBackgroundSync() async {
  await Workmanager().initialize(
    backgroundSyncDispatcher,
    // The worker must run in release builds too.
    isInDebugMode: kDebugMode,
  );
  await Workmanager().registerPeriodicTask(
    'mail-sync',
    _syncTaskName,
    frequency: const Duration(minutes: 15),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
  );
}

/// Top-level entry point invoked by the OS in a background isolate.
@pragma('vm:entry-point')
void backgroundSyncDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      await NotificationService.instance.initialize();
      await _syncAllAccounts();
    } catch (e) {
      print('Background sync error: $e');
    }
    return true;
  });
}

Future<void> _syncAllAccounts() async {
  final database = AppDatabase();
  final repository = EmailRepository(database);
  final secureStorage = SecureStorageService();

  // Apply notification preferences from secure storage.
  final sound = await secureStorage.read('settings_notification_sound');
  final vibration = await secureStorage.read('settings_notification_vibration');
  NotificationService.instance.soundEnabled = sound != 'false';
  NotificationService.instance.vibrationEnabled = vibration != 'false';

  final accounts = await repository.getAccounts();

  // Deliver scheduled emails that became due.
  try {
    await repository.processScheduledEmails();
  } catch (e) {
    print('Background scheduled mail error: $e');
  }

  for (final account in accounts) {
    try {
      final password = await secureStorage.getPassword(account.email);
      if (password == null) continue;

      // Capture the current inbox message ids, then sync from the server.
      final before = await repository.getEmails(account.id, folder: EmailFolder.inbox);
      final beforeIds = before.map((e) => e.messageId).toSet();

      await repository.syncEmails(account.id);

      final after = await repository.getEmails(account.id, folder: EmailFolder.inbox);
      final newEmails = after.where((e) => !beforeIds.contains(e.messageId)).toList();

      if (newEmails.isNotEmpty) {
        final latest = newEmails.first;
        await NotificationService.instance.showNewEmailNotification(
          from: latest.fromName,
          subject: latest.subject,
          id: latest.id,
        );
      }

      // Keep the launcher badge in sync.
      final unread = await repository.getUnreadCount(account.id);
      await NotificationService.instance.setBadge(unread);
    } catch (e) {
      print('Background sync failed for ${account.email}: $e');
    }
  }

  await database.close();
}
