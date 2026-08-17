import 'package:flutter_test/flutter_test.dart';

import 'package:s_mail/core/security/secure_storage_service.dart';
import 'package:s_mail/core/services/settings_service.dart';
import 'package:s_mail/data/local/db/app_database.dart';
import 'package:s_mail/main.dart';

void main() {
  testWidgets('SMailApp renders login screen when no account exists', (tester) async {
    final database = AppDatabase();
    final settings = SettingsService(SecureStorageService());

    await tester.pumpWidget(
      SMailApp(database: database, hasAccount: false, settings: settings),
    );
    await tester.pumpAndSettle();

    expect(find.text('S MAIL'), findsOneWidget);
    expect(find.text('Connect Account'), findsOneWidget);
  });
}
