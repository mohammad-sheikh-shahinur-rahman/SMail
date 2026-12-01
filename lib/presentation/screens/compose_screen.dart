import 'dart:async';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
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
  Timer? _autoSaveTimer;
  bool _isAutoSaving = false;
  Account? _account;

  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _setupInitialValues();
    _startAutoSaveTimer();
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    if (_isListening) _speech.stop();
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
    _account = await _repository.getAccountById(widget.accountId);

    if (widget.initialTo != null && widget.initialTo!.isNotEmpty) {
      _toController.text = widget.initialTo!;
    }

    if (widget.mode == ComposeMode.reply && widget.originalEmail != null) {
      _toController.text = widget.originalEmail!.fromEmail;
      _subjectController.text = "Re: ${widget.originalEmail!.subject}";
    } else if (widget.mode == ComposeMode.replyAll && widget.originalEmail != null) {
      _toController.text = widget.originalEmail!.fromEmail;
      final accountEmail = _account?.email.toLowerCase() ?? '';
      final ccParts = <String>[
        if (widget.originalEmail!.toEmail != null)
          ...widget.originalEmail!.toEmail!
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty && e.toLowerCase() != accountEmail),
      ];
      _ccController.text = ccParts.join(', ');
      _subjectController.text = "Re: ${widget.originalEmail!.subject}";
    } else if (widget.mode == ComposeMode.forward && widget.originalEmail != null) {
      _subjectController.text = "Fwd: ${widget.originalEmail!.subject}";
    }

    // Append per-account signature if available
    if (_account != null && _account!.signature != null && _account!.signature!.trim().isNotEmpty) {
      final sig = _account!.signature!.trim();
      if (!_bodyController.text.contains(sig)) {
        if (_bodyController.text.isEmpty) {
          _bodyController.text = "\n\n-- \n$sig";
        } else {
          _bodyController.text += "\n\n-- \n$sig";
        }
      }
    }

    if (mounted) setState(() {});
  }

  void _startAutoSaveTimer() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      _autoSaveDraft();
    });
  }

  Future<void> _autoSaveDraft() async {
    if (_isSending || _isAutoSaving) return;
    final to = _toController.text.trim();
    final subject = _subjectController.text.trim();
    final body = _bodyController.text.trim();

    if (to.isEmpty && subject.isEmpty && body.isEmpty) return;

    _isAutoSaving = true;
    try {
      await _repository.saveDraft(
        accountId: widget.accountId,
        to: to,
        subject: subject,
        body: body,
      );
    } catch (_) {}
    _isAutoSaving = false;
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
    if (!sel.isValid || sel.isCollapsed) {
      controller.text += "**bold text**";
      return;
    }
    final selected = text.substring(sel.start, sel.end);
    controller.text = text.replaceRange(sel.start, sel.end, "**$selected**");
  }

  void _formatItalic() {
    final controller = _bodyController;
    final text = controller.text;
    final sel = controller.selection;
    if (!sel.isValid || sel.isCollapsed) {
      controller.text += "*italic text*";
      return;
    }
    final selected = text.substring(sel.start, sel.end);
    controller.text = text.replaceRange(sel.start, sel.end, "*$selected*");
  }

  void _formatUnderline() {
    final controller = _bodyController;
    final text = controller.text;
    final sel = controller.selection;
    if (!sel.isValid || sel.isCollapsed) {
      controller.text += "<u>underlined text</u>";
      return;
    }
    final selected = text.substring(sel.start, sel.end);
    controller.text = text.replaceRange(sel.start, sel.end, "<u>$selected</u>");
  }

  void _formatBullet() {
    final controller = _bodyController;
    final text = controller.text;
    final sel = controller.selection;
    if (!sel.isValid) {
      controller.text += "\n• ";
      return;
    }
    controller.text = text.replaceRange(sel.start, sel.end, "\n• ");
  }

  void _insertLink() {
    final urlController = TextEditingController();
    final labelController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'insert_link')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: labelController, decoration: const InputDecoration(labelText: 'Link Text')),
            TextField(controller: urlController, decoration: const InputDecoration(labelText: 'URL (https://...)')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppStrings.t(context, 'cancel'))),
          ElevatedButton(
            onPressed: () {
              final label = labelController.text.trim();
              final url = urlController.text.trim();
              if (url.isNotEmpty) {
                final markdownLink = "[${label.isEmpty ? url : label}]($url)";
                _bodyController.text += markdownLink;
              }
              Navigator.pop(context);
            },
            child: Text(AppStrings.t(context, 'ok')),
          ),
        ],
      ),
    );
  }

  Future<void> _listenVoice() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            if (mounted) setState(() => _isListening = false);
          }
        },
        onError: (errorNotification) {
          if (mounted) setState(() => _isListening = false);
        },
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (result) {
            if (mounted && result.recognizedWords.isNotEmpty) {
              setState(() {
                _bodyController.text += ' ${result.recognizedWords}';
              });
            }
          },
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Speech recognition not available on this device')),
          );
        }
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  Future<void> _send() async {
    final to = _toController.text.trim();
    final subject = _subjectController.text.trim();
    var body = _bodyController.text.trim();

    if (to.isEmpty || subject.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'fill_all_fields'))),
      );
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'email_sent'))),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppStrings.t(context, 'send_failed')),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  Future<void> _saveDraft() async {
    await _repository.saveDraft(
      accountId: widget.accountId,
      to: _toController.text.trim(),
      subject: _subjectController.text.trim(),
      body: _bodyController.text.trim(),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'draft_saved'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String title = AppStrings.t(context, 'compose');
    if (widget.mode == ComposeMode.reply) title = AppStrings.t(context, 'reply');
    if (widget.mode == ComposeMode.forward) title = AppStrings.t(context, 'forward');

    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.close, color: context.onSurface),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            title,
            style: GoogleFonts.inter(color: context.onSurface, fontSize: 20, fontWeight: FontWeight.w700),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.save_outlined, color: context.onSurface54),
              onPressed: _saveDraft,
              tooltip: AppStrings.t(context, 'save_draft'),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
              child: ElevatedButton(
                onPressed: _isSending ? null : _send,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0A84FF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: _isSending
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(AppStrings.t(context, 'send')),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            const Divider(height: 1),
            _buildFieldRow(
              label: AppStrings.t(context, 'recipient_to'),
              controller: _toController,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.person_add_alt_1_outlined, color: _showRecipientDetails ? Colors.blue : context.onSurface38, size: 20),
                    onPressed: () => setState(() => _showRecipientDetails = !_showRecipientDetails),
                  ),
                  IconButton(
                    icon: Icon(_showBccCc ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: context.onSurface38, size: 20),
                    onPressed: () => setState(() => _showBccCc = !_showBccCc),
                  ),
                ],
              ),
            ),
            if (_showRecipientDetails) ...[
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: AppStrings.t(context, 'full_name'), controller: _recipientNameController),
            ],
            if (_showBccCc) ...[
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: AppStrings.t(context, 'recipient_cc'), controller: _ccController),
              const Divider(height: 1, indent: 20),
              _buildFieldRow(label: AppStrings.t(context, 'recipient_bcc'), controller: _bccController),
            ],
            const Divider(height: 1),
            _buildFieldRow(label: AppStrings.t(context, 'subject'), controller: _subjectController),
            const Divider(height: 1),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: TextField(
                  controller: _bodyController,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  style: GoogleFonts.inter(fontSize: 16, height: 1.6, color: context.onSurface),
                  decoration: InputDecoration(
                    hintText: AppStrings.t(context, 'body_hint'),
                    border: InputBorder.none,
                    hintStyle: GoogleFonts.inter(color: context.onSurface45),
                  ),
                ),
              ),
            ),
            if (_attachments.isNotEmpty)
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final att in _attachments)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Chip(
                          label: Text(att.fileName),
                          onDeleted: () => setState(() => _attachments.remove(att)),
                        ),
                      )
                  ],
                ),
              ),
            // Formatter toolbar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: context.onSurface.withOpacity(0.04),
                border: Border(top: BorderSide(color: context.onSurface.withOpacity(0.1))),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.format_bold, color: context.onSurface70),
                    onPressed: _formatBold,
                    tooltip: AppStrings.t(context, 'bold'),
                  ),
                  IconButton(
                    icon: Icon(Icons.format_italic, color: context.onSurface70),
                    onPressed: _formatItalic,
                    tooltip: AppStrings.t(context, 'italic'),
                  ),
                  IconButton(
                    icon: Icon(Icons.format_underlined, color: context.onSurface70),
                    onPressed: _formatUnderline,
                  ),
                  IconButton(
                    icon: Icon(Icons.format_list_bulleted, color: context.onSurface70),
                    onPressed: _formatBullet,
                  ),
                  IconButton(
                    icon: Icon(Icons.link, color: context.onSurface70),
                    onPressed: _insertLink,
                    tooltip: AppStrings.t(context, 'link'),
                  ),
                  IconButton(
                    icon: Icon(_isListening ? Icons.mic : Icons.mic_none, color: _isListening ? Colors.redAccent : context.onSurface70),
                    onPressed: _listenVoice,
                    tooltip: 'Voice Dictation',
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.attach_file, color: context.onSurface70),
                    onPressed: _pickAttachments,
                  ),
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
          SizedBox(
            width: 65,
            child: Text(
              label,
              style: GoogleFonts.inter(color: context.onSurface54, fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              style: GoogleFonts.inter(fontSize: 15, color: context.onSurface),
              decoration: const InputDecoration(border: InputBorder.none, isDense: true),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
