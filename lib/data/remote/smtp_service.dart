import 'dart:typed_data';
import 'package:enough_mail/enough_mail.dart';

class EmailAttachmentData {
  final String fileName;
  final String mimeType;
  final List<int> bytes;
  const EmailAttachmentData({
    required this.fileName,
    required this.mimeType,
    required this.bytes,
  });
}

class SmtpService {
  /// Sends an email. Returns the Message-ID of the sent message on success,
  /// or null on failure. The returned ID allows "undo send" to recall it.
  Future<String?> sendEmail({
    required String fromEmail,
    required String password,
    required String server,
    required int port,
    required String to,
    required String subject,
    required String body,
    String? fromName,
    String? cc,
    String? bcc,
    List<EmailAttachmentData>? attachments,
    String? messageId,
  }) async {
    try {
      final domain = fromEmail.split('@').last;
      final client = SmtpClient(
        domain,
        isLogEnabled: true,
        onBadCertificate: (cert) => true,
      );

      await client.connectToServer(server, port, isSecure: port == 465);
      await client.ehlo();

      if (port == 587 || port == 25) {
        if (client.serverInfo.supportsStartTls) {
          await client.startTls();
        }
      }

      // Try Login mechanism then Plain
      try {
        await client.authenticate(fromEmail, password, AuthMechanism.login);
      } catch (e) {
        print('SMTP Auth Login failed, trying Plain: $e');
        await client.authenticate(fromEmail, password, AuthMechanism.plain);
      }

      final builder = MessageBuilder()
        ..from = [MailAddress(fromName ?? fromEmail, fromEmail)]
        ..to = [MailAddress('', to)]
        ..subject = subject
        ..addTextHtml(body);

      if (messageId != null && messageId.isNotEmpty) {
        builder.addHeader('Message-ID', messageId);
      }

      if (cc != null && cc.trim().isNotEmpty) {
        builder.cc = cc
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .map((e) => MailAddress('', e))
            .toList();
      }
      if (bcc != null && bcc.trim().isNotEmpty) {
        builder.bcc = bcc
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .map((e) => MailAddress('', e))
            .toList();
      }
      if (attachments != null && attachments.isNotEmpty) {
        for (final a in attachments) {
          builder.addBinary(
            Uint8List.fromList(a.bytes),
            MediaType.fromText(
              a.mimeType.isEmpty ? 'application/octet-stream' : a.mimeType,
            ),
            filename: a.fileName,
          );
        }
      }

      final mimeMessage = builder.buildMimeMessage();
      await client.sendMessage(mimeMessage);
      await client.quit();
      final sentId = mimeMessage.getHeaderValue('Message-ID');
      return (sentId != null && sentId.isNotEmpty) ? sentId : messageId;
    } catch (e) {
      print('SMTP Send Error: $e');
      return null;
    }
  }
}
