import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import '../../core/i18n/app_strings.dart';
import '../../core/security/crypto_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../../data/remote/smtp_service.dart';
import '../widgets/glass.dart';

enum ComposeMode { newEmail, reply, replyAll, forward }

class ComposeScreen extends StatefulWidget {
  final AppDatabase database;
  final int accountId;
  final ComposeMode mode;
  final CachedEmail? originalEmail;
  final String? initialTo;

  const ComposeScreen({
    super.key,
    required this.database,
    required this.accountId,
    this.mode = ComposeMode.newEmail,
    this.originalEmail,
    this.initialTo,
  });

  @override
  State<ComposeScreen> createState() => _ComposeScreenState();
}

class _ComposeScreenState extends State<ComposeScreen> {
  final _toController = TextEditingController();
  final _recipientNameController = TextEditingController();
  final _recipientDesignationController = TextEditingController();
  final _ccController = TextEditingController();
  final _bccController = TextEditingController();
  final _subjectController = TextEditingController();
  final _bodyController = TextEditingController();
  late EmailRepository _repository;
  bool _isSending = false;
  bool _showBccCc = false;
  bool _showRecipientDetails = false;
  final List<EmailAttachmentData> _attachments = [];
  bool _encrypt = false;

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _setupInitialValues();
  }

  @override
  void dispose() {
    _toController.dispose();
    _recipientNameController.dispose();
    _recipientDesignationController.dispose();
    _ccController.dispose();
    _bccController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _setupInitialValues() async {
    final account = await _repository.getAccountById(widget.accountId);

    if (widget.initialTo != null && widget.initialTo!.isNotEmpty) {
      _toController.text = widget.initialTo!;
    }

    if (widget.mode == ComposeMode.reply && widget.originalEmail != null) {
      _toController.text = widget.originalEmail!.fromEmail;
      _subjectController.text = "Re: \${widget.originalEmail!.subject}";
    } else if (widget.mode == ComposeMode.replyAll && widget.originalEmail != null) {
      _toController.text = widget.originalEmail!.fromEmail;
      final accountEmail = account?.email.toLowerCase() ?? '';
      final ccParts = <String>[
        if (widget.originalEmail!.toEmail != null)
          ...widget.originalEmail!.toEmail!
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty && e.toLowerCase() != accountEmail),
      ];
      _ccController.text = ccParts.join(', ');
      _subjectController.text = "Re: \${widget.originalEmail!.subject}";
    } else if (widget.mode == ComposeMode.forward && widget.originalEmail != null) {
      _subjectController.text = "Fwd: \${widget.originalEmail!.subject}";
    }

    if (mounted) setState(() {});
  }

  Future<void> _pickAttachments() async {
    final result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result == null || result.files.isEmpty) return;

    final picked = <EmailAttachmentData>[];
    for (final file in result.files) {
      final path = file.path;
      if (path == null) continue;
      final bytes = await File(path).readAsBytes();
      final name = p.basename(path);
      picked.add(EmailAttachmentData(
        fileName: name,
        mimeType: 'application/octet-stream',
        bytes: bytes,
      ));
    }
    setState(() {
      _attachments.addAll(picked);
    });
  }

  void _formatBold() {
    final controller = _bodyController;
    final text = controller.text;
    final sel = controller.selection;
    if (!sel.isValid || sel.isCollapsed) return;
    final selected = text.substring(sel.start, sel.end);
    controller.text = text.replaceRange(sel.start, sel.end, "**\$selected**");
  }

  void _formatItalic() {
    final controller = _bodyController;
    final text = controller.text;
    final sel = controller.selection;
    if (!sel.isValid || sel.isCollapsed) return;
    final selected = text.substring(sel.start, sel.end);
    controller.text = text.replaceRange(sel.start, sel.end, "*\$selected*");
  }

  Future<void> _send() async {
    final to = _toController.text.trim();
    final subject = _subjectController.text.trim();
    var body = _bodyController.text.trim();

    if (to.isEmpty || subject.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    setState(() => _isSending = true);

    final sentId = await _repository.sendEmail(
      accountId: widget.accountId,
      to: to,
      cc: _ccController.text.trim().isEmpty ? null : _ccController.text.trim(),
      bcc: _bccController.text.trim().isEmpty ? null : _bccController.text.trim(),
      recipientName: _recipientNameController.text.trim().isEmpty ? null : _recipientNameController.text.trim(),
      recipientDesignation: _recipientDesignationController.text.trim().isEmpty ? null : _recipientDesignationController.text.trim(),
      subject: subject,
      body: body,
      attachments: _attachments.isEmpty ? null : _attachments,
    );

    if (!mounted) return;
    setState(() => _isSending = false);

    if (sentId != null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email sent successfully')));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to send email'), backgroundColor: Colors.redAccent));
    }
  }

  Future<void> _saveDraft() async {
    await _repository.saveDraft(
      accountId: widget.accountId,
      to: _toController.text.trim(),
      subject: _subjectController.text.trim(),
      body: _bodyController.text.trim(),
    );
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Draft saved')));
  }

  @override
  Widget build(BuildContext context) {
    String title = "Compose";
    if (widget.mode == ComposeMode.reply) title = "Reply";
    if (widget.mode == ComposeMode.forward) title = "Forward";

    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(icon: const Icon(Icons.close, color: Colors.black), onPressed: () => Navigator.pop(context)),
          title: Text(title, style: GoogleFonts.inter(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700)),
          actions: [
            IconButton(icon: const Icon(Icons.save_outlined, color: Colors.black54), onPressed: _saveDraft),
            Padding(
              padding: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
              child: ElevatedButton(
                onPressed: _isSending ? null : _send,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                child: _isSending ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Send'),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            const Divider(height: 1),
            _buildFieldRow(
              label: "To",
              controller: _toController,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.person_add_alt_1_outlined, color: _showRecipientDetails ? Colors.blue : Colors.black38, size: 20),
                    onPressed: () => setState(() => _showRecipientDetails = !_showRecipientDetails),
                  ),
                  IconButton(
                    icon: Icon(_showBccCc ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: Colors.black38, size: 20),
                    onPressed: () => setState(() => _showBccCc = !_showBccCc),
                  ),
                ],
              ),
            ),
            if (_showRecipientDetails) ...[
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: "Name", controller: _recipientNameController),
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: "Title", controller: _recipientDesignationController),
            ],
            if (_showBccCc) ...[
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: "Cc", controller: _ccController),
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: "Bcc", controller: _bccController),
            ],
            const Divider(height: 1),
            _buildFieldRow(label: "Subject", controller: _subjectController),
            const Divider(height: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: TextField(
                  controller: _bodyController,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: GoogleFonts.inter(fontSize: 16, height: 1.6),
                  decoration: const InputDecoration(hintText: 'Write your message...', border: InputBorder.none),
                ),
              ),
            ),
            if (_attachments.isNotEmpty)
              SizedBox(height: 44, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [for (final att in _attachments) Padding(padding: const EdgeInsets.only(right: 8), child: Chip(label: Text(att.fileName), onDeleted: () => setState(() => _attachments.remove(att))))])),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.format_bold, color: Colors.black54), onPressed: _formatBold),
                  IconButton(icon: const Icon(Icons.format_italic, color: Colors.black54), onPressed: _formatItalic),
                  IconButton(icon: const Icon(Icons.attach_file, color: Colors.black54), onPressed: _pickAttachments),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldRow({required String label, required TextEditingController controller, Widget? trailing}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 60, child: Text(label, style: GoogleFonts.inter(color: Colors.black45, fontSize: 15, fontWeight: FontWeight.w500))),
          Expanded(child: TextField(controller: controller, style: GoogleFonts.inter(fontSize: 15), decoration: const InputDecoration(border: InputBorder.none, isDense: true))),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
