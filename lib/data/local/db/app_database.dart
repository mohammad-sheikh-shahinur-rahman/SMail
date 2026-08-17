import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

/// Folder names used to categorize cached emails.
class EmailFolder {
  static const inbox = 'INBOX';
  static const sent = 'Sent';
  static const drafts = 'Drafts';
  static const trash = 'Trash';
  static const archive = 'Archive';

  static const all = [inbox, sent, drafts, trash, archive];
}

class Accounts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get email => text().withLength(min: 3, max: 255).unique()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get imapServer => text()();
  IntColumn get imapPort => integer()();
  TextColumn get smtpServer => text()();
  IntColumn get smtpPort => integer()();
  TextColumn get signature => text().nullable()();
}

class CachedEmails extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  TextColumn get messageId => text().unique()();
  TextColumn get fromName => text()();
  TextColumn get fromEmail => text()();
  TextColumn get toEmail => text().nullable()();
  TextColumn get ccEmail => text().nullable()();
  TextColumn get bccEmail => text().nullable()();
  TextColumn get subject => text()();
  TextColumn get bodyHtml => text().nullable()();
  TextColumn get bodyText => text().nullable()();
  DateTimeColumn get receivedAt => dateTime()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  BoolColumn get isStarred => boolean().withDefault(const Constant(false))();
  BoolColumn get hasAttachments => boolean().withDefault(const Constant(false))();
  TextColumn get folder => text().withDefault(const Constant(EmailFolder.inbox))();
  // When set, the email is hidden from its folder until this time passes.
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
}

class Attachments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get emailId => integer().references(CachedEmails, #id)();
  TextColumn get fileName => text()();
  TextColumn get mimeType => text().nullable()();
  IntColumn get size => integer().nullable()();
  TextColumn get localPath => text().nullable()();
}

class EmailRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  TextColumn get name => text()();
  // Condition: which field to match (from/subject/body)
  TextColumn get conditionField => text()();
  TextColumn get conditionValue => text()();
  // Action: star/archive/delete/markRead
  TextColumn get action => text()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
}

/// Emails queued to be sent at a later time.
class ScheduledEmails extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  TextColumn get to => text()();
  TextColumn get cc => text().nullable()();
  TextColumn get bcc => text().nullable()();
  TextColumn get subject => text()();
  TextColumn get body => text()();
  // Optional personalized greeting header for the recipient.
  TextColumn get recipientName => text().nullable()();
  TextColumn get recipientDesignation => text().nullable()();
  // JSON array of {fileName, mimeType, bytes(base64)}
  TextColumn get attachments => text().nullable()();
  DateTimeColumn get sendAt => dateTime()();
  // pending / sent / failed
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime().withDefault(Constant(DateTime.fromMillisecondsSinceEpoch(0)))();
}

/// Senders that should be automatically moved to Trash.
class BlockedSenders extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  // A full email address or a domain pattern like "@spam.com"
  TextColumn get pattern => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(Constant(DateTime.fromMillisecondsSinceEpoch(0)))();
}

/// Reusable compose templates.
class EmailTemplates extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  TextColumn get name => text()();
  TextColumn get subject => text()();
  TextColumn get body => text()();
}

/// Contacts learned from sent/received mail.
class Contacts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get accountId => integer().references(Accounts, #id)();
  TextColumn get email => text()();
  TextColumn get name => text()();
  DateTimeColumn get lastSeen => dateTime().withDefault(Constant(DateTime.fromMillisecondsSinceEpoch(0)))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {accountId, email},
      ];
}

@DriftDatabase(tables: [
  Accounts,
  CachedEmails,
  Attachments,
  EmailRules,
  ScheduledEmails,
  BlockedSenders,
  EmailTemplates,
  Contacts,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(accounts, accounts.signature);
            await m.addColumn(cachedEmails, cachedEmails.toEmail);
            await m.addColumn(cachedEmails, cachedEmails.ccEmail);
            await m.addColumn(cachedEmails, cachedEmails.bccEmail);
            await m.addColumn(cachedEmails, cachedEmails.hasAttachments);
            await m.addColumn(cachedEmails, cachedEmails.folder);
            await m.createTable(attachments);
            await m.createTable(emailRules);
          }
          if (from < 3) {
            await m.addColumn(cachedEmails, cachedEmails.snoozedUntil);
            await m.createTable(scheduledEmails);
            await m.createTable(blockedSenders);
            await m.createTable(emailTemplates);
            await m.createTable(contacts);
          }
          if (from < 4) {
            // If we are upgrading from version 3, we need to add these columns.
            // If we are upgrading from < 3, createTable(scheduledEmails) was already
            // called above, which includes these columns by default.
            if (from == 3) {
              try {
                await m.addColumn(scheduledEmails, scheduledEmails.recipientName);
              } catch (_) {} // Ignore if already exists (handles failed migration recovery)
              try {
                await m.addColumn(scheduledEmails, scheduledEmails.recipientDesignation);
              } catch (_) {}
            }
          }
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'smail.sqlite'));
    return NativeDatabase(file);
  });
}
