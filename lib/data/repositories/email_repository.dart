import 'dart:convert';
import 'dart:io';
import 'package:enough_mail/enough_mail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../core/security/secure_storage_service.dart';
import '../local/db/app_database.dart';
import '../remote/imap_service.dart';
import '../remote/smtp_service.dart';
import 'package:drift/drift.dart';

class EmailRepository {
  final AppDatabase database;
  final ImapService imapService = ImapService();
  final SmtpService smtpService = SmtpService();
  final SecureStorageService secureStorage = SecureStorageService();

  EmailRepository(this.database);

  // ---------------------------------------------------------------------------
  // Queries
  // ---------------------------------------------------------------------------

  Stream<List<CachedEmail>> watchEmails(
    int accountId, {
    String folder = EmailFolder.inbox,
    String? searchQuery,
    bool starredOnly = false,
    bool includeSnoozed = false,
  }) {
    final query = database.select(database.cachedEmails)
      ..where((t) => t.accountId.equals(accountId));

    if (starredOnly) {
      query.where((t) => t.isStarred.equals(true));
    } else {
      query.where((t) => t.folder.equals(folder));
    }

    if (!includeSnoozed) {
      query.where((t) =>
          t.snoozedUntil.isNull() |
          t.snoozedUntil.isSmallerThanValue(DateTime.now()));
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      query.where((t) =>
          t.subject.contains(searchQuery) |
          t.fromName.contains(searchQuery) |
          t.fromEmail.contains(searchQuery) |
          t.bodyText.contains(searchQuery));
    }

    return (query..orderBy([(t) => OrderingTerm(expression: t.receivedAt, mode: OrderingMode.desc)])).watch();
  }

  Stream<int> watchUnreadCount(int accountId) {
    final query = database.select(database.cachedEmails)
      ..where((t) =>
          t.accountId.equals(accountId) &
          t.isRead.equals(false) &
          t.folder.equals(EmailFolder.inbox) &
          (t.snoozedUntil.isNull() | t.snoozedUntil.isSmallerThanValue(DateTime.now())));
    return query.watch().map((rows) => rows.length);
  }

  Future<int> getUnreadCount(int accountId) async {
    final query = database.select(database.cachedEmails)
      ..where((t) =>
          t.accountId.equals(accountId) &
          t.isRead.equals(false) &
          t.folder.equals(EmailFolder.inbox) &
          (t.snoozedUntil.isNull() | t.snoozedUntil.isSmallerThanValue(DateTime.now())));
    final result = await query.get();
    return result.length;
  }

  Future<List<CachedEmail>> getEmails(int accountId, {String? folder, bool includeSnoozed = false}) async {
    final query = database.select(database.cachedEmails)
      ..where((t) => t.accountId.equals(accountId));
    if (folder != null) {
      query.where((t) => t.folder.equals(folder));
    }
    if (!includeSnoozed) {
      query.where((t) =>
          t.snoozedUntil.isNull() |
          t.snoozedUntil.isSmallerThanValue(DateTime.now()));
    }
    return query.get();
  }

  Future<CachedEmail?> getEmailById(int id) async {
    return await (database.select(database.cachedEmails)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // ---------------------------------------------------------------------------
  // Accounts
  // ---------------------------------------------------------------------------

  Future<List<Account>> getAccounts() async {
    return await database.select(database.accounts).get();
  }

  Future<Account?> getAccountById(int id) async {
    return await (database.select(database.accounts)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> updateAccount(Account account) async {
    await (database.update(database.accounts)..where((t) => t.id.equals(account.id)))
        .write(AccountsCompanion(
      name: Value(account.name),
      signature: Value(account.signature),
    ));
  }

  Future<void> deleteAccount(Account account) async {
    await secureStorage.deleteCredentials(account.email);
    await (database.delete(database.cachedEmails)..where((t) => t.accountId.equals(account.id))).go();
    await (database.delete(database.accounts)..where((t) => t.id.equals(account.id))).go();
  }

  // ---------------------------------------------------------------------------
  // Email mutations
  // ---------------------------------------------------------------------------

  Future<void> toggleStar(int id, bool isStarred) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(CachedEmailsCompanion(isStarred: Value(!isStarred)));
  }

  Future<void> markAsRead(int id) async {
    await _setRead(id, true);
  }

  Future<void> markAsUnread(int id) async {
    await _setRead(id, false);
  }

  Future<void> _setRead(int id, bool read) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(CachedEmailsCompanion(isRead: Value(read)));
    final email = await getEmailById(id);
    if (email != null) {
      final account = await getAccountById(email.accountId);
      if (account != null) {
        final password = await secureStorage.getPassword(account.email);
        if (password != null) {
          imapService.setSeen(
            email: account.email,
            password: password,
            server: account.imapServer,
            port: account.imapPort,
            folder: email.folder,
            messageId: email.messageId,
            seen: read,
          );
        }
      }
    }
  }

  Future<void> deleteEmail(int id) async {
    final email = await getEmailById(id);
    if (email == null) return;
    await (database.delete(database.cachedEmails)..where((t) => t.id.equals(id))).go();
  }

  Future<void> archiveEmail(int id) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(const CachedEmailsCompanion(folder: Value(EmailFolder.archive)));
  }

  Future<void> unarchiveEmail(int id) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(const CachedEmailsCompanion(folder: Value(EmailFolder.inbox)));
  }

  Future<void> bulkMarkRead(List<int> ids, {bool read = true}) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.isIn(ids)))
        .write(CachedEmailsCompanion(isRead: Value(read)));
  }

  Future<void> bulkDelete(List<int> ids) async {
    await (database.delete(database.cachedEmails)..where((t) => t.id.isIn(ids))).go();
  }

  /// Purges emails in Trash or Spam folders older than [daysThreshold] (default 30 days).
  Future<int> purgeOldTrashAndSpam({int daysThreshold = 30}) async {
    final cutoff = DateTime.now().subtract(Duration(days: daysThreshold));
    return await (database.delete(database.cachedEmails)
      ..where((t) =>
          (t.folder.equals(EmailFolder.trash) | t.folder.equals('Spam')) &
          t.receivedAt.isSmallerThanValue(cutoff)))
        .go();
  }

  Future<void> bulkArchive(List<int> ids) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.isIn(ids)))
        .write(const CachedEmailsCompanion(folder: Value(EmailFolder.archive)));
  }

  Future<void> bulkToggleStar(List<int> ids, {required bool star}) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.isIn(ids)))
        .write(CachedEmailsCompanion(isStarred: Value(star)));
  }

  Future<void> snoozeEmail(int id, DateTime until) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(CachedEmailsCompanion(snoozedUntil: Value(until)));
  }

  Future<void> unsnoozeEmail(int id) async {
    await (database.update(database.cachedEmails)..where((t) => t.id.equals(id)))
        .write(const CachedEmailsCompanion(snoozedUntil: Value(null)));
  }

  // ---------------------------------------------------------------------------
  // Sync & Remote Ops
  // ---------------------------------------------------------------------------

  Future<int> syncFolder(int accountId, String folder, {int limit = 30}) async {
    final account = await getAccountById(accountId);
    if (account == null) return 0;
    final password = await secureStorage.getPassword(account.email);
    if (password == null) return 0;

    final messages = await imapService.fetchLatestEmails(
      email: account.email,
      password: password,
      server: account.imapServer,
      port: account.imapPort,
      folder: folder,
      limit: limit,
    );

    int newCount = 0;
    for (final msg in messages) {
      if (await _saveMessage(msg, account.id, folder: folder)) newCount++;
    }
    return newCount;
  }

  Future<void> syncEmails(int accountId) async {
    await syncFolder(accountId, EmailFolder.inbox);
  }

  Future<int> syncFolderOlder(int accountId, String folder, {int offset = 0, int limit = 30}) async {
    final account = await getAccountById(accountId);
    if (account == null) return 0;
    final password = await secureStorage.getPassword(account.email);
    if (password == null) return 0;
    final messages = await imapService.fetchOlderEmails(
      email: account.email, password: password, server: account.imapServer, port: account.imapPort,
      folder: folder, offset: offset, limit: limit,
    );
    int newCount = 0;
    for (final msg in messages) { if (await _saveMessage(msg, account.id, folder: folder)) newCount++; }
    return newCount;
  }

  Future<int> searchServerEmails(int accountId, String query, {String folder = EmailFolder.inbox}) async {
    final account = await getAccountById(accountId);
    if (account == null) return 0;
    final password = await secureStorage.getPassword(account.email);
    if (password == null) return 0;
    final messages = await imapService.searchEmails(
      email: account.email, password: password, server: account.imapServer, port: account.imapPort,
      folder: folder, query: query,
    );
    int newCount = 0;
    for (final msg in messages) { if (await _saveMessage(msg, account.id, folder: folder)) newCount++; }
    return newCount;
  }

  // ---------------------------------------------------------------------------
  // Sending & Drafts
  // ---------------------------------------------------------------------------

  Future<String?> sendEmail({
    required int accountId,
    required String to,
    required String subject,
    required String body,
    String? cc,
    String? bcc,
    String? recipientName,
    String? recipientDesignation,
    List<EmailAttachmentData>? attachments,
  }) async {
    final account = await getAccountById(accountId);
    if (account == null) return null;
    final password = await secureStorage.getPassword(account.email);
    if (password == null) return null;

    final fullHtml = _wrapInLuxuryTemplate(
      content: body,
      recipientName: recipientName,
      recipientDesignation: recipientDesignation,
    );

    final sentId = await smtpService.sendEmail(
      fromEmail: account.email, fromName: account.name, password: password,
      server: account.smtpServer, port: account.smtpPort,
      to: to, cc: cc, bcc: bcc, subject: subject, body: fullHtml,
      attachments: attachments,
    );

    if (sentId != null) {
      await database.into(database.cachedEmails).insert(
        CachedEmailsCompanion.insert(
          accountId: accountId, messageId: sentId, fromName: account.name, fromEmail: account.email,
          toEmail: Value(to), ccEmail: Value(cc), bccEmail: Value(bcc),
          subject: subject, bodyHtml: Value(fullHtml), bodyText: Value(body),
          receivedAt: DateTime.now(), isRead: Value(true), folder: Value(EmailFolder.sent),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
    return sentId;
  }

  Future<void> saveDraft({
    required int accountId,
    required String to,
    required String subject,
    required String body,
  }) async {
    await database.into(database.cachedEmails).insert(
      CachedEmailsCompanion.insert(
        accountId: accountId,
        messageId: 'draft-${DateTime.now().microsecondsSinceEpoch}',
        fromName: '', fromEmail: '',
        toEmail: Value(to),
        subject: subject,
        bodyText: Value(body),
        receivedAt: DateTime.now(),
        isRead: Value(true),
        folder: Value(EmailFolder.drafts),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  // ---------------------------------------------------------------------------
  // Extra Features
  // ---------------------------------------------------------------------------

  Future<List<ScheduledEmail>> getScheduledEmails(int accountId) async {
    return await (database.select(database.scheduledEmails)
          ..where((t) => t.accountId.equals(accountId) & t.status.equals('pending'))).get();
  }

  Future<void> cancelScheduledEmail(int id) async {
    await (database.delete(database.scheduledEmails)..where((t) => t.id.equals(id))).go();
  }

  Future<void> scheduleEmail({
    required int accountId, required String to, required String subject, required String body,
    required DateTime sendAt, String? cc, String? bcc, String? recipientName, String? recipientDesignation,
    List<EmailAttachmentData>? attachments,
  }) async {
    await database.into(database.scheduledEmails).insert(
      ScheduledEmailsCompanion.insert(
        accountId: accountId, to: to, cc: Value(cc), bcc: Value(bcc),
        subject: subject, body: body, recipientName: Value(recipientName), recipientDesignation: Value(recipientDesignation),
        sendAt: sendAt, createdAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> addBlockedSender(int accountId, String pattern) async {
    await database.into(database.blockedSenders).insert(
      BlockedSendersCompanion.insert(accountId: accountId, pattern: pattern.trim().toLowerCase(), createdAt: Value(DateTime.now())),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> removeBlockedSender(int id) async {
    await (database.delete(database.blockedSenders)..where((t) => t.id.equals(id))).go();
  }

  Future<List<BlockedSender>> getBlockedSenders(int accountId) async {
    return await (database.select(database.blockedSenders)..where((t) => t.accountId.equals(accountId))).get();
  }

  Future<void> addRule(EmailRulesCompanion rule) async {
    await database.into(database.emailRules).insert(rule);
  }

  Future<void> toggleRule(int id, bool active) async {
    await (database.update(database.emailRules)..where((t) => t.id.equals(id)))
        .write(EmailRulesCompanion(enabled: Value(active)));
  }

  Future<List<EmailRule>> getRules(int accountId) async {
    return await (database.select(database.emailRules)..where((t) => t.accountId.equals(accountId))).get();
  }

  Future<void> deleteRule(int id) async {
    await (database.delete(database.emailRules)..where((t) => t.id.equals(id))).go();
  }

  Future<void> addTemplate({required int accountId, required String name, required String subject, required String body}) async {
    await database.into(database.emailTemplates).insert(
      EmailTemplatesCompanion.insert(accountId: accountId, name: name, subject: subject, body: body),
    );
  }

  Future<List<EmailTemplate>> getTemplates(int accountId) async {
    return await (database.select(database.emailTemplates)..where((t) => t.accountId.equals(accountId))).get();
  }

  Future<void> deleteTemplate(int id) async {
    await (database.delete(database.emailTemplates)..where((t) => t.id.equals(id))).go();
  }

  Future<List<Attachment>> getAttachments(int emailId) async {
    return await (database.select(database.attachments)..where((t) => t.emailId.equals(emailId))).get();
  }

  Future<List<Contact>> getContacts(int accountId) async {
    return await (database.select(database.contacts)..where((t) => t.accountId.equals(accountId))).get();
  }

  Future<void> deleteContact(int id) async {
    await (database.delete(database.contacts)..where((t) => t.id.equals(id))).go();
  }

  Future<void> processScheduledEmails() async {
    final now = DateTime.now();
    final pending = await (database.select(database.scheduledEmails)
          ..where((t) => t.status.equals('pending') & t.sendAt.isSmallerOrEqualValue(now)))
        .get();

    for (final scheduled in pending) {
      final account = await getAccountById(scheduled.accountId);
      if (account == null) continue;
      final password = await secureStorage.getPassword(account.email);
      if (password == null) continue;

      List<EmailAttachmentData>? attachmentData;
      if (scheduled.attachments != null) {
        try {
          final List<dynamic> list = jsonDecode(scheduled.attachments!);
          attachmentData = list.map((e) => EmailAttachmentData(
            fileName: e['fileName'],
            mimeType: e['mimeType'],
            bytes: base64Decode(e['bytes']),
          )).toList();
        } catch (_) {}
      }

      final fullHtml = _wrapInLuxuryTemplate(
        content: scheduled.body,
        recipientName: scheduled.recipientName,
        recipientDesignation: scheduled.recipientDesignation,
      );

      final sentId = await smtpService.sendEmail(
        fromEmail: account.email,
        fromName: account.name,
        password: password,
        server: account.smtpServer,
        port: account.smtpPort,
        to: scheduled.to,
        cc: scheduled.cc,
        bcc: scheduled.bcc,
        subject: scheduled.subject,
        body: fullHtml,
        attachments: attachmentData,
      );

      if (sentId != null) {
        await (database.update(database.scheduledEmails)..where((t) => t.id.equals(scheduled.id)))
            .write(const ScheduledEmailsCompanion(status: Value('sent')));
        
        await database.into(database.cachedEmails).insert(
          CachedEmailsCompanion.insert(
            accountId: scheduled.accountId,
            messageId: sentId,
            fromName: account.name,
            fromEmail: account.email,
            toEmail: Value(scheduled.to),
            ccEmail: Value(scheduled.cc),
            bccEmail: Value(scheduled.bcc),
            subject: scheduled.subject,
            bodyHtml: Value(fullHtml),
            bodyText: Value(scheduled.body),
            receivedAt: DateTime.now(),
            isRead: Value(true),
            folder: Value(EmailFolder.sent),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      } else {
         await (database.update(database.scheduledEmails)..where((t) => t.id.equals(scheduled.id)))
            .write(const ScheduledEmailsCompanion(status: Value('failed')));
      }
    }
  }

  Future<int> getAttachmentStorageBytes() async {
    final rows = await (database.select(database.attachments)..where((t) => t.size.isNotNull())).get();
    return rows.fold<int>(0, (sum, a) => sum + (a.size ?? 0));
  }

  Future<void> clearAttachments() async {
    final rows = await database.select(database.attachments).get();
    for (final a in rows) {
      final path = a.localPath;
      if (path != null && path.isNotEmpty) {
        try { final file = File(path); if (await file.exists()) await file.delete(); } catch (_) {}
      }
    }
    await database.delete(database.attachments).go();
  }

  Future<List<CachedEmail>> getThreadEmails(int accountId, String subject, {int? excludeId}) async {
    final cleanSubject = subject.replaceAll(RegExp(r'^(Re|Fwd):\s*', caseSensitive: false), '').trim();
    final query = database.select(database.cachedEmails)
      ..where((t) => t.accountId.equals(accountId) & t.subject.contains(cleanSubject));
    if (excludeId != null) query.where((t) => t.id.equals(excludeId).not());
    return query.get();
  }

  String buildEml(CachedEmail email) {
    return "From: \${email.fromName} <\${email.fromEmail}>\nSubject: \${email.subject}\n\n\${email.bodyText ?? ''}";
  }

  // ---------------------------------------------------------------------------
  // Internal Helpers
  // ---------------------------------------------------------------------------

  Future<bool> _saveMessage(MimeMessage msg, int accountId, {String folder = EmailFolder.inbox}) async {
    final messageId = msg.getHeaderValue('Message-ID') ?? msg.hashCode.toString();
    final existing = await (database.select(database.cachedEmails)..where((t) => t.messageId.equals(messageId))).getSingleOrNull();
    if (existing != null) return false;

    final hasAtt = msg.hasAttachments();

    final insertedId = await database.into(database.cachedEmails).insert(
      CachedEmailsCompanion.insert(
        accountId: accountId, messageId: messageId, fromName: msg.from?.first.personalName ?? msg.fromEmail ?? 'Unknown',
        fromEmail: msg.fromEmail ?? '', toEmail: Value(msg.to?.map((a) => a.email).join(', ') ?? ''),
        subject: msg.decodeSubject() ?? '(No Subject)', bodyHtml: Value(msg.decodeTextHtmlPart()), bodyText: Value(msg.decodeTextPlainPart()),
        receivedAt: msg.decodeDate() ?? DateTime.now(), isRead: Value(false), folder: Value(folder),
        hasAttachments: Value(hasAtt),
      ),
    );

    if (hasAtt) {
      try {
        final List<MimePart> attachmentParts = [];
        void collectAttachments(MimePart part) {
          final fileName = part.decodeFileName();
          if (fileName != null) {
            attachmentParts.add(part);
          }
          if (part.parts != null) {
            for (final subPart in part.parts!) {
              collectAttachments(subPart);
            }
          }
        }
        collectAttachments(msg);

        for (final part in attachmentParts) {
          final filename = part.decodeFileName() ?? 'attachment_${DateTime.now().millisecondsSinceEpoch}';
          final mimeType = part.mediaType.toString();
          final bytes = part.decodeContentBinary();

          if (bytes != null && bytes.isNotEmpty) {
            final appDir = await getApplicationDocumentsDirectory();
            final file = File(p.join(appDir.path, 'attachments', filename));
            await file.parent.create(recursive: true);
            await file.writeAsBytes(bytes);

            await database.into(database.attachments).insert(
              AttachmentsCompanion.insert(
                emailId: insertedId,
                fileName: filename,
                mimeType: Value(mimeType),
                size: Value(bytes.length),
                localPath: Value(file.path),
              ),
            );
          }
        }
      } catch (e) {
        print('Attachment saving error: $e');
      }
    }

    return true;
  }

  String _wrapInLuxuryTemplate({required String content, String? recipientName, String? recipientDesignation}) {
    final year = DateTime.now().year;
    final formattedContent = content.replaceAll('\n', '<br>');
    final recipientSection = (recipientName != null && recipientName.isNotEmpty) ? """<div class="recipient-section"><p class="rec-name">$recipientName</p>\${recipientDesignation != null && recipientDesignation.isNotEmpty ? '<p class="rec-title">\$recipientDesignation</p>' : ''}</div>""" : "";
    return """
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #fcfcfc; margin: 0; padding: 0; color: #1a1a1a; }
        .wrapper { padding: 80px 50px; max-width: 700px; margin: 40px auto; background-color: #ffffff; border: 1px solid #e2e8f0; }
        .header-logo { margin-bottom: 60px; border-bottom: 3px solid #1a1a1a; display: inline-block; padding-bottom: 12px; }
        .header-logo span { font-size: 11px; font-weight: 900; letter-spacing: 5px; text-transform: uppercase; }
        .recipient-section { margin-bottom: 50px; }
        .rec-name { font-size: 24px; font-weight: 800; margin: 0; }
        .rec-title { font-size: 15px; color: #718096; text-transform: uppercase; }
        .content { font-size: 18px; line-height: 1.95; color: #2d3748; min-height: 300px; }
        .signature-area { margin-top: 100px; padding-top: 40px; border-top: 1px solid #edf2f7; }
        .sig-name { font-weight: 900; font-size: 20px; }
        .footer-minimal { margin-top: 120px; color: #cbd5e0; font-size: 11px; }
    </style>
</head>
<body>
    <div class="wrapper">
        <div class="header-logo"><span>Official Correspondence</span></div>
        $recipientSection
        <div class="content">$formattedContent</div>
        <div class="signature-area">
            <p>Sincerely,</p>
            <p class="sig-name">Mohammad Sheikh Shahinur Rahman</p>
            <p>Software Engineer &bull; CTO &bull; DevOps Architect<br>Independent Researcher &bull; Writer & Poet</p>
            <p><strong>+1 (347) 470-1879</strong></p>
        </div>
        <div class="footer-minimal"><p>&copy; $year Mohammad Sheikh Shahinur Rahman</p></div>
    </div>
</body>
</html>""";
  }
}
