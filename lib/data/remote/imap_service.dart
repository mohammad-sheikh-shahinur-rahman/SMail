import 'dart:async';
import 'dart:convert';
import 'package:enough_mail/enough_mail.dart';
import 'package:http/http.dart' as http;

Future<List<String>> _resolveMailServersAndIPs(String domain) async {
  final servers = <String>[];
  try {
    // 1. Resolve MX records via Google DNS
    final mxResponse = await http.get(
      Uri.parse('https://dns.google/resolve?name=$domain&type=MX'),
    ).timeout(const Duration(seconds: 3));

    if (mxResponse.statusCode == 200) {
      final json = jsonDecode(mxResponse.body);
      final answers = json['Answer'] as List?;
      if (answers != null) {
        for (final ans in answers) {
          final data = ans['data'] as String?;
          if (data != null) {
            final parts = data.split(' ');
            final target = parts.last.replaceAll(RegExp(r'\.$'), '').trim();
            if (target.isNotEmpty) {
              servers.add(target);
              // 2. Resolve A record (IP) for each MX target
              try {
                final aResp = await http.get(
                  Uri.parse('https://dns.google/resolve?name=$target&type=A'),
                ).timeout(const Duration(seconds: 2));
                if (aResp.statusCode == 200) {
                  final aJson = jsonDecode(aResp.body);
                  final aAnswers = aJson['Answer'] as List?;
                  if (aAnswers != null) {
                    for (final aAns in aAnswers) {
                      final ip = aAns['data'] as String?;
                      if (ip != null && ip.contains('.')) {
                        servers.add(ip.trim());
                      }
                    }
                  }
                }
              } catch (_) {}
            }
          }
        }
      }
    }
  } catch (_) {}
  return servers;
}

class ImapService {
  Future<({bool success, int workingPort, String workingServer, String? error})> testConnection({
    required String email,
    required String password,
    required String server,
    int port = 993,
  }) async {
    final domain = email.contains('@') ? email.split('@').last : '';

    // Fetch MX records & direct IP addresses from Google DNS
    final mxServers = domain.isNotEmpty ? await _resolveMailServersAndIPs(domain) : <String>[];

    final serversToTry = <String>{
      server.trim(),
      ...mxServers,
      if (server.startsWith('mail.')) server.substring(5) else 'mail.$server',
      if (domain.isNotEmpty) domain,
      if (domain.isNotEmpty) 'mail.$domain',
    }.toList();

    String? lastError;
    final portsToTry = [port, if (port == 993) 143 else 993];

    for (final srv in serversToTry) {
      if (srv.isEmpty) continue;
      for (final p in portsToTry) {
        try {
          final isSecure = (p == 993);
          final client = ImapClient(isLogEnabled: true, onBadCertificate: (cert) => true);

          await (() async {
            await client.connectToServer(srv, p, isSecure: isSecure);
            await client.login(email, password);
            await client.logout();
          })().timeout(const Duration(seconds: 4));

          print('IMAP Connection SUCCESS: $srv:$p');
          return (success: true, workingPort: p, workingServer: srv, error: null);
        } catch (e) {
          print('IMAP Try Failed ($srv:$p): $e');
          lastError = e.toString();
        }
      }
    }

    return (success: false, workingPort: port, workingServer: server, error: lastError);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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
    final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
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

  /// Listens for real-time / periodic mail updates on the server folder.
  Timer startIdleListener({
    required String email,
    required String password,
    required String server,
    required int port,
    String folder = 'INBOX',
    required Function() onNewMail,
  }) {
    return Timer.periodic(const Duration(seconds: 30), (_) async {
      final client = ImapClient(isLogEnabled: false, onBadCertificate: (cert) => true);
      try {
        await client.connectToServer(server, port, isSecure: port == 993);
        await client.login(email, password);
        await _select(client, folder);
        onNewMail();
        await client.logout();
      } catch (e) {
        print('IMAP Push Poll Error: $e');
      }
    });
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
