import 'package:enough_mail/enough_mail.dart';

class ImapService {
  Future<bool> testConnection({
    required String email,
    required String password,
    required String server,
    required int port,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);
      await client.logout();
      return true;
    } catch (e) {
      print('IMAP Connection Error: $e');
      return false;
    }
  }

  /// Fetches the latest messages from a specific folder (defaults to INBOX).
  Future<List<MimeMessage>> fetchLatestEmails({
    required String email,
    required String password,
    required String server,
    required int port,
    String folder = 'INBOX',
    int limit = 20,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);

      await _select(client, folder);
      final fetchResult = await client.fetchRecentMessages(
        messageCount: limit,
        criteria: 'BODY.PEEK[]',
      );

      await client.logout();
      return fetchResult.messages;
    } catch (e) {
      print('IMAP Fetch Error: $e');
      return [];
    }
  }

  /// Searches a folder on the server using IMAP SEARCH and returns matching
  /// messages (capped at [limit] for sanity).
  Future<List<MimeMessage>> searchEmails({
    required String email,
    required String password,
    required String server,
    required int port,
    String folder = 'INBOX',
    required String query,
    int limit = 50,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);
      await _select(client, folder);

      // OR the common fields so the server does the heavy lifting.
      final criteria = 'OR OR FROM "$query" SUBJECT "$query" TEXT "$query"';
      final searchResult = await client.searchMessages(searchCriteria: criteria);
      final ids = searchResult.matchingSequence?.toList() ?? const <int>[];
      if (ids.isEmpty) {
        await client.logout();
        return [];
      }

      // Take the newest matches.
      final wanted = ids.length > limit ? ids.sublist(ids.length - limit) : ids;
      final fetchResult = await client.fetchMessages(
        MessageSequence.fromIds(wanted),
        'BODY.PEEK[]',
      );
      await client.logout();
      return fetchResult.messages;
    } catch (e) {
      print('IMAP Search Error: $e');
      return [];
    }
  }

  /// Fetches a batch of messages older than the last [limit] messages.
  /// [offset] is how many of the newest messages to skip.
  Future<List<MimeMessage>> fetchOlderEmails({
    required String email,
    required String password,
    required String server,
    required int port,
    String folder = 'INBOX',
    int offset = 0,
    int limit = 30,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);
      final box = await _select(client, folder);

      final total = box.messagesExists;
      final upper = total - offset;
      final lower = (upper - limit + 1) < 1 ? 1 : (upper - limit + 1);
      if (upper < 1 || lower > upper) {
        await client.logout();
        return [];
      }

      final fetchResult = await client.fetchMessages(
        MessageSequence.fromRange(lower, upper),
        'BODY.PEEK[]',
      );
      await client.logout();
      return fetchResult.messages;
    } catch (e) {
      print('IMAP Fetch Older Error: $e');
      return [];
    }
  }

  /// Lists all folders (mailboxes) available on the server.
  Future<List<String>> listFolders({
    required String email,
    required String password,
    required String server,
    required int port,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);
      final mailboxes = await client.listMailboxes();
      await client.logout();
      return mailboxes.map((m) => m.path).toList();
    } catch (e) {
      print('IMAP List Folders Error: $e');
      return [];
    }
  }

  /// Moves a message (by Message-ID lookup) from one folder to another.
  Future<bool> moveMessage({
    required String email,
    required String password,
    required String server,
    required int port,
    required String sourceFolder,
    required String targetFolder,
    required String messageId,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);

      if (sourceFolder.isEmpty || sourceFolder.toUpperCase() == 'INBOX') {
        await client.selectInbox();
      } else {
        await client.selectMailboxByPath(sourceFolder);
      }

      final seqId = await _findSequenceId(client, messageId);
      if (seqId == null) {
        await client.logout();
        return false;
      }

      // Ensure the target mailbox exists.
      final mailboxes = await client.listMailboxes(recursive: true);
      Mailbox? target = mailboxes.firstWhereOrNull(
        (m) => m.path.toLowerCase() == targetFolder.toLowerCase(),
      );
      if (target == null) {
        await client.createMailbox(targetFolder);
        final reListed = await client.listMailboxes(recursive: true);
        target = reListed.firstWhereOrNull(
          (m) => m.path.toLowerCase() == targetFolder.toLowerCase(),
        );
      }
      if (target == null) {
        await client.logout();
        return false;
      }

      await client.move(
        MessageSequence.fromId(seqId),
        targetMailbox: target,
      );

      await client.logout();
      return true;
    } catch (e) {
      print('IMAP Move Error: $e');
      return false;
    }
  }

  /// Deletes a message permanently (marks \Deleted + expunge).
  Future<bool> deleteMessage({
    required String email,
    required String password,
    required String server,
    required int port,
    required String folder,
    required String messageId,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);

      if (folder.isEmpty || folder.toUpperCase() == 'INBOX') {
        await client.selectInbox();
      } else {
        await client.selectMailboxByPath(folder);
      }

      final seqId = await _findSequenceId(client, messageId);
      if (seqId == null) {
        await client.logout();
        return false;
      }

      await client.markDeleted(MessageSequence.fromId(seqId));
      await client.expunge();
      await client.logout();
      return true;
    } catch (e) {
      print('IMAP Delete Error: $e');
      return false;
    }
  }

  /// Marks a message as seen/unseen on the server.
  Future<bool> setSeen({
    required String email,
    required String password,
    required String server,
    required int port,
    required String folder,
    required String messageId,
    required bool seen,
  }) async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(server, port, isSecure: port == 993);
      await client.login(email, password);

      if (folder.isEmpty || folder.toUpperCase() == 'INBOX') {
        await client.selectInbox();
      } else {
        await client.selectMailboxByPath(folder);
      }

      final seqId = await _findSequenceId(client, messageId);
      if (seqId == null) {
        await client.logout();
        return false;
      }

      if (seen) {
        await client.markSeen(MessageSequence.fromId(seqId));
      } else {
        await client.markUnseen(MessageSequence.fromId(seqId));
      }

      await client.logout();
      return true;
    } catch (e) {
      print('IMAP SetSeen Error: $e');
      return false;
    }
  }

  Future<Mailbox> _select(ImapClient client, String folder) async {
    if (folder.isEmpty || folder.toUpperCase() == 'INBOX') {
      return client.selectInbox();
    }
    return client.selectMailboxByPath(folder);
  }

  /// Finds the sequence id for a message by searching its Message-ID header.
  Future<int?> _findSequenceId(ImapClient client, String messageId) async {
    final searchResult = await client.searchMessages(
      searchCriteria: 'HEADER "Message-ID" "$messageId"',
    );
    final ids = searchResult.matchingSequence?.toList() ?? const <int>[];
    if (ids.isEmpty) return null;
    return ids.first;
  }
}

/// Small extension so we don't need package:collection here.
extension _FirstWhereOrNull<T> on List<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}
