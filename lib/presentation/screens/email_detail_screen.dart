import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:photo_view/photo_view.dart';
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/i18n/app_strings.dart';
import '../../core/security/crypto_service.dart';
import '../../core/services/avatar_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../widgets/glass.dart';
import 'compose_screen.dart';
import 'contacts_screen.dart';

class EmailDetailScreen extends StatefulWidget {
  final CachedEmail email;
  final AppDatabase database;

  const EmailDetailScreen({super.key, required this.email, required this.database});

  @override
  State<EmailDetailScreen> createState() => _EmailDetailScreenState();
}

class _EmailDetailScreenState extends State<EmailDetailScreen> {
  static const _green = Color(0xFF0B8043);
  // Light grey card background; adapts to dark mode.
  Color get _cardGrey =>
      Theme.of(context).brightness == Brightness.dark ? const Color(0xFF2A2A30) : const Color(0xFFF2F3F5);
  static const _linkBlue = Color(0xFF1A73E8);

  late EmailRepository _repository;
  late CachedEmail _activeEmail;
  late bool _isStarred;
  String? _decryptedBody;
  bool _isDecrypting = false;
  List<Attachment> _attachments = [];
  List<CachedEmail> _threadEmails = [];
  bool _showQuoted = false;

  final FlutterTts _tts = FlutterTts();
  bool _isPlayingTts = false;

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _activeEmail = widget.email;
    _isStarred = widget.email.isStarred;
    _loadThread();
    _loadAttachments();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _toggleTts() async {
    if (_isPlayingTts) {
      await _tts.stop();
      if (mounted) setState(() => _isPlayingTts = false);
    } else {
      final text = "${_activeEmail.subject}. From ${_activeEmail.fromName}. ${_activeEmail.bodyText ?? _activeEmail.bodyHtml?.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '') ?? ''}";
      await _tts.setLanguage("en-US");
      await _tts.setPitch(1.0);
      await _tts.speak(text);
      if (mounted) setState(() => _isPlayingTts = true);
      _tts.setCompletionHandler(() {
        if (mounted) setState(() => _isPlayingTts = false);
      });
    }
  }

  void _copyEmailBody() {
    final text = _activeEmail.bodyText ?? _activeEmail.bodyHtml?.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '') ?? '';
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Email copied to clipboard!')),
    );
  }

  Future<void> _exportToPdfAndPrint() async {
    try {
      final pdf = pw.Document();
      final bodyText = _activeEmail.bodyText ?? _activeEmail.bodyHtml?.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '') ?? '';

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(_activeEmail.subject, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 12),
                pw.Text('From: ${_activeEmail.fromName} <${_activeEmail.fromEmail}>', style: const pw.TextStyle(fontSize: 12)),
                pw.Text('To: ${_activeEmail.toEmail ?? ''}', style: const pw.TextStyle(fontSize: 12)),
                pw.Text('Date: ${DateFormat('EEE, MMM d, yyyy, h:mm a').format(_activeEmail.receivedAt)}', style: const pw.TextStyle(fontSize: 12)),
                pw.Divider(),
                pw.SizedBox(height: 12),
                pw.Text(bodyText, style: const pw.TextStyle(fontSize: 14)),
              ],
            );
          },
        ),
      );

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save(),
        name: 'email_${_activeEmail.id}.pdf',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF Export failed: $e')),
      );
    }
  }

  Future<void> _snoozeFor(Duration duration) async {
    final customTime = DateTime.now().add(duration);
    await _repository.snoozeEmail(_activeEmail.id, customTime);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Snoozed until ${DateFormat('MMM d, h:mm a').format(customTime)}')),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _loadThread() async {
    final thread = await _repository.getThreadEmails(
      _activeEmail.accountId,
      _activeEmail.subject,
      excludeId: _activeEmail.id,
    );
    if (mounted) setState(() => _threadEmails = thread);
  }

  Future<void> _loadAttachments() async {
    final atts = await _repository.getAttachments(_activeEmail.id);
    if (mounted) setState(() => _attachments = atts);
  }

  void _openThreadEmail(CachedEmail email) {
    setState(() {
      _activeEmail = email;
      _isStarred = email.isStarred;
      _decryptedBody = null;
      _showQuoted = false;
      _attachments = [];
    });
    _loadThread();
    _loadAttachments();
  }

  void _toggleStar() {
    setState(() => _isStarred = !_isStarred);
    _repository.toggleStar(_activeEmail.id, !_isStarred);
  }

  String get _displayBody {
    if (_decryptedBody != null) return _decryptedBody!;
    final raw = _activeEmail.bodyText ?? _activeEmail.bodyHtml ?? '';
    return raw;
  }

  bool get _isEncryptedBody => CryptoService.isEncrypted(_displayBody);

  Future<void> _decrypt() async {
    final passphrase = await _askPassphrase();
    if (passphrase == null) return;
    setState(() => _isDecrypting = true);
    final result = await CryptoService.decrypt(_displayBody, passphrase);
    if (mounted) {
      setState(() {
        _isDecrypting = false;
        if (result != null) {
          _decryptedBody = result;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppStrings.t(context, 'decrypt_failed')), backgroundColor: Colors.redAccent),
          );
        }
      });
    }
  }

  Future<String?> _askPassphrase() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'decryption_passphrase')),
        content: TextField(
          controller: controller,
          obscureText: true,
          decoration: InputDecoration(hintText: AppStrings.t(context, 'enter_passphrase')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.t(context, 'cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(AppStrings.t(context, 'decrypt')),
          ),
        ],
      ),
    );
    return (result == null || result.isEmpty) ? null : result;
  }

  Future<void> _deleteEmail() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'delete_email_title')),
        content: Text(AppStrings.t(context, 'delete_email_msg')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppStrings.t(context, 'cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'delete')),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repository.deleteEmail(_activeEmail.id);
      if (mounted) Navigator.pop(context);
    }
  }

  Future<void> _archiveEmail() async {
    if (_activeEmail.folder == EmailFolder.archive) {
      await _repository.unarchiveEmail(_activeEmail.id);
    } else {
      await _repository.archiveEmail(_activeEmail.id);
    }
    if (mounted) Navigator.pop(context);
  }

  Future<void> _markUnread() async {
    await _repository.markAsUnread(_activeEmail.id);
    if (mounted) Navigator.pop(context);
  }

  Future<void> _downloadAttachmentToDevice(Attachment attachment) async {
    final path = attachment.localPath;
    if (path == null || !File(path).existsSync()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'not_downloaded'))),
      );
      return;
    }

    try {
      final bytes = await File(path).readAsBytes();
      final downloadsDir = Directory('/storage/emulated/0/Download');
      Directory targetDir = downloadsDir;
      if (!targetDir.existsSync()) {
        targetDir = await getApplicationDocumentsDirectory();
      }

      final saveFile = File(p.join(targetDir.path, attachment.fileName));
      await saveFile.writeAsBytes(bytes);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved to Downloads: ${attachment.fileName}'),
          backgroundColor: const Color(0xFF0A84FF),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save error: $e')),
      );
    }
  }

  Widget _buildAttachmentTile(Attachment att) {
    final isCalendar = att.fileName.toLowerCase().endsWith('.ics') || (att.mimeType ?? '').contains('calendar');
    if (isCalendar) {
      return _buildCalendarEventCard(att);
    }

    final isImage = (att.mimeType ?? '').startsWith('image/') && att.localPath != null;
    final file = att.localPath != null ? File(att.localPath!) : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.onSurface.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.onSurface.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isImage && file != null && file.existsSync())
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: () => _openAttachment(att),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    file,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          Row(
            children: [
              Icon(
                isImage ? Icons.image_outlined : Icons.insert_drive_file_outlined,
                color: const Color(0xFF0A84FF),
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      att.fileName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: context.onSurface),
                    ),
                    if (att.size != null)
                      Text(
                        _formatSize(att.size!),
                        style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.visibility_outlined, size: 20, color: Color(0xFF0A84FF)),
                onPressed: () => _openAttachment(att),
                tooltip: 'View',
              ),
              IconButton(
                icon: const Icon(Icons.file_download_outlined, size: 20, color: Color(0xFF0A84FF)),
                onPressed: () => _downloadAttachmentToDevice(att),
                tooltip: 'Download',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarEventCard(Attachment att) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A84FF).withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF0A84FF).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.event, color: Color(0xFF0A84FF), size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Calendar Meeting Invitation',
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: context.onSurface),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(att.fileName, style: GoogleFonts.inter(fontSize: 13, color: context.onSurface70)),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => _openAttachment(att),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0A84FF), foregroundColor: Colors.white),
            icon: const Icon(Icons.calendar_month, size: 16),
            label: const Text('Open Event'),
          ),
        ],
      ),
    );
  }

  Future<void> _openAttachment(Attachment attachment) async {
    final path = attachment.localPath;
    if (path == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'not_downloaded'))),
      );
      return;
    }

    final lowerPath = path.toLowerCase();
    final isImage = (attachment.mimeType ?? '').startsWith('image/') ||
        lowerPath.endsWith('.jpg') ||
        lowerPath.endsWith('.jpeg') ||
        lowerPath.endsWith('.png') ||
        lowerPath.endsWith('.webp') ||
        lowerPath.endsWith('.gif');
    final isPdf = (attachment.mimeType ?? '') == 'application/pdf' || lowerPath.endsWith('.pdf');

    if (isImage) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(attachment.fileName, style: const TextStyle(color: Colors.white)),
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: PhotoView(
              imageProvider: FileImage(File(path)),
            ),
          ),
        ),
      );
      return;
    }

    if (isPdf) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(
              title: Text(attachment.fileName),
            ),
            body: PDFView(
              filePath: path,
              enableSwipe: true,
              swipeHorizontal: false,
              autoSpacing: true,
              pageFling: true,
            ),
          ),
        ),
      );
      return;
    }

    final result = await OpenFilex.open(path);
    if (result.type != ResultType.done && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'could_not_open', args: {'m': result.message}))),
      );
    }
  }

  void _openMoreMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            ListTile(
              leading: Icon(_isStarred ? Icons.star : Icons.star_border),
              title: Text(_isStarred ? AppStrings.t(context, 'remove_star') : AppStrings.t(context, 'add_star')),
              onTap: () {
                Navigator.pop(context);
                _toggleStar();
              },
            ),
            ListTile(
              leading: const Icon(Icons.mark_email_read_outlined),
              title: Text(AppStrings.t(context, 'mark_unread')),
              onTap: () {
                Navigator.pop(context);
                _markUnread();
              },
            ),
            ListTile(
              leading: Icon(
                _activeEmail.folder == EmailFolder.archive
                    ? Icons.unarchive_outlined
                    : Icons.archive_outlined,
              ),
              title: Text(
                _activeEmail.folder == EmailFolder.archive
                    ? AppStrings.t(context, 'unarchive')
                    : AppStrings.t(context, 'archive'),
              ),
              onTap: () {
                Navigator.pop(context);
                _archiveEmail();
              },
            ),
            if (_activeEmail.snoozedUntil != null)
              ListTile(
                leading: const Icon(Icons.snooze_outlined, color: Colors.blueAccent),
                title: Text(AppStrings.t(context, 'unsnooze')),
                onTap: () {
                  Navigator.pop(context);
                  _repository.unsnoozeEmail(_activeEmail.id);
                  Navigator.pop(context);
                },
              )
            else
              ListTile(
                leading: const Icon(Icons.snooze_outlined),
                title: Text(AppStrings.t(context, 'snooze')),
                onTap: () {
                  Navigator.pop(context);
                  _showSnoozePicker();
                },
              ),
            ListTile(
              leading: const Icon(Icons.block, color: Colors.orange),
              title: Text(AppStrings.t(context, 'block_sender')),
              onTap: () {
                Navigator.pop(context);
                _blockSender();
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined, color: Color(0xFF0A84FF)),
              title: const Text('Export to PDF / Print'),
              onTap: () {
                Navigator.pop(context);
                _exportToPdfAndPrint();
              },
            ),
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: Text(AppStrings.t(context, 'export_eml')),
              onTap: () {
                Navigator.pop(context);
                _exportEml();
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.redAccent),
              title: Text(AppStrings.t(context, 'delete'), style: const TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.pop(context);
                _deleteEmail();
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showSnoozePicker() {
    final now = DateTime.now();
    final options = <(String, DateTime)>[
      ('snooze_1h', now.add(const Duration(hours: 1))),
      ('snooze_3h', now.add(const Duration(hours: 3))),
      ('snooze_tomorrow', DateTime(now.year, now.month, now.day).add(const Duration(days: 1, hours: 8))),
      ('snooze_week', now.add(const Duration(days: 7))),
    ];
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppStrings.t(context, 'snooze_until'),
                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            for (final (label, until) in options)
              ListTile(
                leading: Icon(Icons.schedule, color: context.onSurface54),
                title: Text(AppStrings.t(context, label), style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _repository.snoozeEmail(_activeEmail.id, until);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppStrings.t(
                        context,
                        'snoozed_until',
                        args: {'t': DateFormat('MMM d, h:mm a').format(until)},
                      )),
                    ),
                  );
                  Navigator.pop(context);
                },
              ),
            ListTile(
              leading: const Icon(Icons.edit_calendar, color: Color(0xFF0A84FF)),
              title: Text('Pick Custom Date & Time', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: const Color(0xFF0A84FF))),
              onTap: () async {
                Navigator.pop(sheetContext);
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date == null) return;
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time == null) return;
                final customDateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
                await _repository.snoozeEmail(_activeEmail.id, customDateTime);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Snoozed until ${DateFormat('MMM d, h:mm a').format(customDateTime)}')),
                  );
                }
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _blockSender() async {
    final sender = _activeEmail.fromEmail.trim();
    if (sender.isEmpty) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'block_sender_title')),
        content: Text(AppStrings.t(context, 'block_sender_msg', args: {'sender': sender})),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'block_sender'), style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repository.addBlockedSender(_activeEmail.accountId, sender);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'sender_blocked'))),
        );
      }
    }
  }

  Future<void> _exportEml() async {
    final eml = _repository.buildEml(_activeEmail);
    final fileName = '${_activeEmail.subject.replaceAll(RegExp(r'[^\w\- ]+'), '_').trim()}.eml';
    final output = await FilePicker.platform.saveFile(
      dialogTitle: 'Export email',
      fileName: fileName,
      type: FileType.custom,
      allowedExtensions: ['eml'],
    );
    if (output == null) return;
    try {
      await File(output).writeAsString(eml, flush: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'exported_to', args: {'path': output}))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'export_failed', args: {'e': '$e'}))),
        );
      }
    }
  }

  void _showRecipients() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
      _recipientTile(Icons.person_outline, AppStrings.t(context, 'from'), "${_activeEmail.fromName} <${_activeEmail.fromEmail}>"),
      _recipientTile(Icons.arrow_forward, AppStrings.t(context, 'recipient_to'), _activeEmail.toEmail),
      if (_activeEmail.ccEmail != null && _activeEmail.ccEmail!.isNotEmpty)
        _recipientTile(Icons.people_outline, AppStrings.t(context, 'recipient_cc'), _activeEmail.ccEmail),
      if (_activeEmail.bccEmail != null && _activeEmail.bccEmail!.isNotEmpty)
        _recipientTile(Icons.visibility_off_outlined, AppStrings.t(context, 'recipient_bcc'), _activeEmail.bccEmail),
      _recipientTile(Icons.schedule, 'Date', _formatFullTime(_activeEmail.receivedAt)),
      _recipientTile(Icons.lock_outline, 'Security', 'Standard TLS Encryption'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recipientTile(IconData icon, String label, String? value) {
    return ListTile(
      leading: Icon(icon, color: context.onSurface54, size: 20),
      title: Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.black45)),
      subtitle: Text(
        value ?? '',
        style: GoogleFonts.inter(fontSize: 14, color: context.onSurface87),
      ),
    );
  }

  void _showReactions() {
    const emojis = ['😀', '😂', '😍', '👍', '🙏', '🎉', '❤️', '😮'];
    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.t(context, 'react_to_email'),
                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: emojis.map((e) {
                  return InkWell(
                    onTap: () {
                      Navigator.pop(sheetContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppStrings.t(context, 'reacted_with', args: {'e': e}))),
                      );
                    },
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _cardGrey,
                        shape: BoxShape.circle,
                      ),
                      child: Text(e, style: const TextStyle(fontSize: 22)),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCompose(ComposeMode mode) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ComposeScreen(
          database: widget.database,
          accountId: _activeEmail.accountId,
          mode: mode,
          originalEmail: _activeEmail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: context.onSurface, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _activeEmail.folder == EmailFolder.archive
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
              color: context.onSurface,
              size: 22,
            ),
            onPressed: _archiveEmail,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: context.onSurface, size: 22),
            onPressed: _deleteEmail,
          ),
          IconButton(
            icon: Icon(Icons.mark_email_unread_outlined, color: context.onSurface, size: 22),
            onPressed: _markUnread,
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: context.onSurface, size: 22),
            onPressed: _openMoreMenu,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final email in _threadEmails) _buildCollapsedCard(email),
            _buildExpandedCard(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Thread cards
  // ---------------------------------------------------------------------------

  Widget _buildCollapsedCard(CachedEmail email) {
    final preview = _stripHtml(email.bodyText ?? email.bodyHtml ?? '');
    return GlassCard(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(16),
      tint: _cardGrey,
      opacity: 0.7,
      boxShadow: const [],
      onTap: () => _openThreadEmail(email),
      child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AvatarService.colorFor(email.fromEmail),
              child: Text(
                AvatarService.instance.initialFor(email.fromName, email.fromEmail),
                style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          email.fromName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: context.onSurface87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatShortTime(email.receivedAt),
                        style: GoogleFonts.inter(fontSize: 11, color: context.onSurface38),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email.subject,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: context.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45),
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }

  // ---------------------------------------------------------------------------
  // Active email card
  // ---------------------------------------------------------------------------

  Widget _buildExpandedCard() {
    final email = _activeEmail;
    return GlassCard(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
      borderRadius: BorderRadius.circular(16),
      opacity: 0.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sender row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AvatarService.colorFor(email.fromEmail),
                child: Text(
                  AvatarService.instance.initialFor(email.fromName, email.fromEmail),
                  style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            email.fromName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: context.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _formatShortTime(email.receivedAt),
                          style: GoogleFonts.inter(fontSize: 11, color: context.onSurface45),
                        ),
                      ],
                    ),
                    Text(
                      "<${email.fromEmail}>",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(fontSize: 12, color: context.onSurface54),
                    ),
                    const SizedBox(height: 2),
                    InkWell(
                      onTap: _showRecipients,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                AppStrings.t(context, 'to_me'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45),
                              ),
                            ),
                            Icon(Icons.arrow_drop_down, size: 16, color: context.onSurface38),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.reply, color: context.onSurface45, size: 22),
                onPressed: () => _openCompose(ComposeMode.reply),
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: context.onSurface45, size: 22),
                onPressed: _openMoreMenu,
              ),
            ],
          ),

          const SizedBox(height: 6),
          // Action Bar for Read Aloud, AI Summary, Copy & Reactions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(_isPlayingTts ? Icons.volume_off : Icons.volume_up, color: _isPlayingTts ? Colors.redAccent : context.onSurface45, size: 20),
                onPressed: _toggleTts,
                tooltip: 'Read Aloud',
              ),
              IconButton(
                icon: const Icon(Icons.auto_awesome, color: Color(0xFF0A84FF), size: 20),
                onPressed: _showAiSummary,
                tooltip: 'AI Summary',
              ),
              IconButton(
                icon: Icon(Icons.copy_outlined, color: context.onSurface45, size: 20),
                onPressed: _copyEmailBody,
                tooltip: 'Copy Email',
              ),
              IconButton(
                icon: Icon(Icons.sentiment_satisfied_alt_outlined, color: context.onSurface45, size: 20),
                onPressed: _showReactions,
                tooltip: 'Reactions',
              ),
            ],
          ),

          // Subject & Body in SelectionArea so all text can be long-pressed and copied
          SelectionArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSecurityWarningBanner(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 8, 0),
                  child: Text(
                    email.subject,
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: context.onSurface,
                      height: 1.3,
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                const Divider(height: 1, thickness: 0.5, indent: 0, endIndent: 8),
                const SizedBox(height: 8),

                // Body
                _buildBody(),
              ],
            ),
          ),

          // Attachments
          if (_attachments.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              AppStrings.t(context, 'attachments_count', args: {'n': '${_attachments.length}'}),
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: context.onSurface54,
              ),
            ),
            const SizedBox(height: 8),
            for (final att in _attachments) _buildAttachmentTile(att),
          ],

          // Smart Reply Chips
          _buildSmartReplyChips(),
        ],
      ),
    );
  }

  Widget _buildSecurityWarningBanner() {
    final fromEmail = _activeEmail.fromEmail.toLowerCase();
    final body = (_activeEmail.bodyText ?? _activeEmail.bodyHtml ?? '').toLowerCase();
    final isSuspicious = body.contains('urgent action') || body.contains('password reset') || body.contains('bank account') || fromEmail.contains('unknown');

    if (!isSuspicious) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Security Notice: Be cautious with external links or urgent requests in this email.',
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: context.onSurface87),
            ),
          ),
        ],
      ),
    );
  }

  void _showAiSummary() {
    final bodyText = _activeEmail.bodyText ?? _activeEmail.bodyHtml?.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '') ?? '';
    final sentences = bodyText.split(RegExp(r'[.\n]')).where((s) => s.trim().length > 10).toList();
    final summaryPoints = sentences.take(3).map((s) => '• ${s.trim()}').join('\n\n');

    showModalBottomSheet(
      context: context,
      backgroundColor: context.sheetBackground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: Color(0xFF0A84FF)),
                const SizedBox(width: 8),
                Text('AI Email Summary', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              summaryPoints.isEmpty ? 'No summary points available.' : summaryPoints,
              style: GoogleFonts.inter(fontSize: 14, height: 1.5, color: context.onSurface),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSmartReplyChips() {
    final chips = [
      'Sounds good, thank you!',
      'I have received this and will review soon.',
      'Thanks for the update!',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            const Icon(Icons.auto_awesome, size: 14, color: Color(0xFF0A84FF)),
            const SizedBox(width: 4),
            Text('Smart Reply Suggestions', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: context.onSurface54)),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: chips.map((replyText) {
            return ActionChip(
              avatar: const Icon(Icons.reply, size: 14),
              label: Text(replyText, style: GoogleFonts.inter(fontSize: 12)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ComposeScreen(
                      database: widget.database,
                      accountId: _activeEmail.accountId,
                      mode: ComposeMode.reply,
                      originalEmail: _activeEmail,
                      initialTo: _activeEmail.fromEmail,
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_isEncryptedBody && _decryptedBody == null)
            _buildEncryptedBanner()
          else if (_decryptedBody != null)
            _buildTextBody(_decryptedBody!)
          else if (_activeEmail.bodyHtml != null && _activeEmail.bodyHtml!.isNotEmpty)
            Html(
              data: _activeEmail.bodyHtml!,
              style: {
                "body": Style(
                  fontSize: FontSize(15),
                  fontFamily: GoogleFonts.inter().fontFamily,
                  lineHeight: LineHeight.em(1.5),
                  color: context.onSurface87,
                  margin: Margins.zero,
                  padding: HtmlPaddings.zero,
                ),
              },
            )
          else
            _buildTextBody(_activeEmail.bodyText ?? AppStrings.t(context, 'no_content')),
        ],
      ),
    );
  }

  Widget _buildTextBody(String text) {
    final quoted = _quotedPart(text);
    final main = quoted != null ? text.substring(0, text.length - quoted.length) : text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: _linkifiedText(main.trim()),
        ),
        if (quoted != null) ...[
          if (_showQuoted)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _cardGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                quoted.trim(),
                style: GoogleFonts.inter(fontSize: 13, height: 1.5, color: context.onSurface54),
              ),
            ),
          InkWell(
            onTap: () => setState(() => _showQuoted = !_showQuoted),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                _showQuoted
                    ? AppStrings.t(context, 'hide_quoted')
                    : AppStrings.t(context, 'show_quoted'),
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _linkBlue,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Makes URLs, email addresses and phone numbers tappable in a text body.
  Widget _linkifiedText(String text) {
    final style = GoogleFonts.inter(
      fontSize: 15,
      height: 1.6,
      color: context.onSurface87,
    );
    final linkStyle = style.copyWith(
      color: _linkBlue,
      decoration: TextDecoration.underline,
    );

    final pattern = RegExp(
      r'(https?://[^\s<>()]+|www\.[^\s<>()]+|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|\+?[0-9][0-9 .\-]{7,})',
    );
    final spans = <InlineSpan>[];
    var last = 0;
    for (final match in pattern.allMatches(text)) {
      if (match.start > last) {
        spans.add(TextSpan(text: text.substring(last, match.start)));
      }
      final raw = match.group(0)!;
      spans.add(TextSpan(
        text: raw,
        style: linkStyle,
        recognizer: TapGestureRecognizer()
          ..onTap = () => _launch(raw),
      ));
      last = match.end;
    }
    if (last < text.length) {
      spans.add(TextSpan(text: text.substring(last)));
    }
    return Text.rich(TextSpan(style: style, children: spans));
  }

  Future<void> _launch(String raw) async {
    var target = raw;
    if (raw.startsWith('www.')) {
      target = 'https://$raw';
    } else if (raw.contains('@') && !raw.startsWith('mailto:')) {
      target = 'mailto:$raw';
    } else if (RegExp(r'^\+?[0-9][0-9 .\-]{7,}$').hasMatch(raw)) {
      target = 'tel:${raw.replaceAll(' ', '')}';
    }
    try {
      final ok = await launchUrl(Uri.parse(target));
      if (!ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'could_not_open_link'))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'could_not_open_link'))),
        );
      }
    }
  }

  String? _quotedPart(String text) {
    final lines = text.split('\n');
    for (var i = 0; i < lines.length; i++) {
      if (lines[i].trimLeft().startsWith('>')) {
        return lines.sublist(i).join('\n');
      }
    }
    return null;
  }

  Widget _buildEncryptedBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.3)),
      ),
      child: _isDecrypting
          ? const Center(
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.teal),
              ),
            )
          : Column(
              children: [
                const Icon(Icons.lock, color: Colors.teal, size: 28),
                const SizedBox(height: 8),
                Text(
                  AppStrings.t(context, 'encrypted_banner'),
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _decrypt,
                  icon: const Icon(Icons.lock_open, size: 18),
                  label: Text(AppStrings.t(context, 'decrypt_passphrase')),
                ),
              ],
            ),
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom bar
  // ---------------------------------------------------------------------------

  Widget _buildBottomBar() {
    return GlassCard(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      opacity: 0.8,
      boxShadow: const [],
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Quick actions
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Row(
                children: [
                  Text(
                    AppStrings.t(context, 'quick_actions'),
                    style: GoogleFonts.inter(fontSize: 12, color: context.onSurface45),
                  ),
                  const Spacer(),
                  _actionChip(Icons.snooze_outlined, AppStrings.t(context, 'snooze'), _showSnoozePicker),
                  const SizedBox(width: 8),
                  _actionChip(Icons.block, AppStrings.t(context, 'block_sender'), _blockSender),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Action pills
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildActionPill(
                      icon: Icons.reply,
                      label: AppStrings.t(context, 'reply'),
                      onTap: () => _openCompose(ComposeMode.reply),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildActionPill(
                      icon: Icons.forward,
                      label: AppStrings.t(context, 'forward'),
                      onTap: () => _openCompose(ComposeMode.forward),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildSmileyButton(),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Bottom navigation
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: context.onSurface.withOpacity(0.06))),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  StreamBuilder<int>(
                    stream: _repository.watchUnreadCount(_activeEmail.accountId),
                    builder: (context, snapshot) {
                      final count = snapshot.data ?? 0;
                      return _buildNavItem(
                        icon: Icons.inbox_outlined,
                        color: _green,
                        badge: count,
                        onTap: () => Navigator.pop(context),
                      );
                    },
                  ),
                  _buildNavItem(
                    icon: Icons.people_outline,
                    color: context.onSurface38,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ContactsScreen(
                            database: widget.database,
                            accountId: _activeEmail.accountId,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionChip(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: _cardGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: context.onSurface54),
            const SizedBox(width: 4),
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionPill({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: _green,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSmileyButton() {
    return Material(
      color: _green,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: _showReactions,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(Icons.mood, color: Colors.white, size: 22),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    int badge = 0,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: color, size: 24),
            if (badge > 0)
              Positioned(
                right: -8,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD93025),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  constraints: const BoxConstraints(minWidth: 17),
                  child: Text(
                    badge > 99 ? '99+' : '$badge',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  String _stripHtml(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  String _formatShortTime(DateTime date) {
    final now = DateTime.now();
    if (date.day == now.day && date.month == now.month && date.year == now.year) {
      return DateFormat('h:mm a').format(date);
    }
    return DateFormat('MMM d').format(date);
  }

  String _formatFullTime(DateTime date) {
    final now = DateTime.now();
    if (date.day == now.day && date.month == now.month && date.year == now.year) {
      return DateFormat('h:mm a').format(date);
    }
    return DateFormat('MMM d, h:mm a').format(date);
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
