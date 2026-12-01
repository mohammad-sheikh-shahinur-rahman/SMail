import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/security/secure_storage_service.dart';
import 'core/services/background_sync_service.dart';
import 'core/services/notification_service.dart';
import 'core/services/settings_service.dart';
import 'data/local/db/app_database.dart';
import 'data/repositories/email_repository.dart';
import 'presentation/screens/inbox_screen.dart';
import 'presentation/screens/lock_screen.dart';
import 'presentation/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = SecureStorageService();
  final settings = SettingsService(storage);
  final database = AppDatabase();

  bool hasAccount = false;

  try {
    // Load settings and initialize services
    await Future.wait([
      settings.load().timeout(const Duration(seconds: 5)),
      NotificationService.instance.initialize().timeout(const Duration(seconds: 5)),
    ]);

    // Push notification preferences into the notification service.
    NotificationService.instance.soundEnabled = settings.soundEnabled;
    NotificationService.instance.vibrationEnabled = settings.vibrationEnabled;

    // Background sync registration
    if (settings.autoSync) {
      registerBackgroundSync().catchError((e) => debugPrint('Sync error: $e'));
    }

    // Check for existing account
    final accounts = await database.select(database.accounts).get();
    hasAccount = accounts.isNotEmpty;
  } catch (e, stack) {
    debugPrint('Initialization error: $e\n$stack');
    // We proceed to runApp even on error so the user doesn't see a white screen forever.
    // The app might be in a degraded state but it's better than nothing.
  }

  runApp(SMailApp(
    database: database,
    hasAccount: hasAccount,
    settings: settings,
  ));

  // Background tasks that don't need to block app startup
  _runPostStartupTasks(database);
}

Future<void> _runPostStartupTasks(AppDatabase database) async {
  final repo = EmailRepository(database);
  // Send any scheduled emails that became due while the app was closed.
  try {
    await repo.processScheduledEmails();
    await repo.purgeOldTrashAndSpam();
  } catch (e) {
    debugPrint('Scheduled email/purge processing error: $e');
  }
}

class SMailApp extends StatelessWidget {
  final AppDatabase database;
  final bool hasAccount;
  final SettingsService settings;

  const SMailApp({
    super.key,
    required this.database,
    required this.hasAccount,
    required this.settings,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return MaterialApp(
          title: 'S MAIL',
          debugShowCheckedModeBanner: false,
          themeMode: settings.themeMode,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          locale: settings.locale,
          supportedLocales: const [Locale('en'), Locale('bn')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: _buildHome(),
          builder: (context, child) {
            // Global error handler to prevent white screens in debug/production
            ErrorWidget.builder = (FlutterErrorDetails details) {
              return Scaffold(
                body: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red, size: 48),
                        const SizedBox(height: 16),
                        const Text('Application Error', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(details.exception.toString(), textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              );
            };
            return child!;
          },
        );
      },
    );
  }

  Widget _buildHome() {
    final mainHome = hasAccount
        ? InboxScreen(database: database, settings: settings)
        : LoginScreen(database: database, settings: settings);

    if (!settings.lockEnabled) return mainHome;
    return LockScreen(settings: settings, child: mainHome);
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final baseTheme = ThemeData(brightness: brightness);
    return baseTheme.copyWith(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.black,
        primary: isDark ? Colors.white : Colors.black,
        surface: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFBFBFB),
        brightness: brightness,
      ),
      scaffoldBackgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFFBFBFB),
      textTheme: GoogleFonts.interTextTheme(baseTheme.textTheme),
    );
  }
}
