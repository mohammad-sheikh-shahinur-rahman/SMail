import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:drift/drift.dart' hide Column;
import '../../core/i18n/app_strings.dart';
import '../../core/services/notification_service.dart';
import '../../core/services/settings_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/repositories/email_repository.dart';
import '../widgets/glass.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  final AppDatabase database;
  final Account account;
  final SettingsService settings;

  const SettingsScreen({
    super.key,
    required this.database,
    required this.account,
    required this.settings,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late EmailRepository _repository;
  final _signatureController = TextEditingController();
  List<EmailRule> _rules = [];
  List<EmailTemplate> _templates = [];
  List<BlockedSender> _blocked = [];
  int _storageBytes = 0;
  bool _themeMode = false; // false = light, true = dark
  bool _autoSync = false;
  String _language = 'en';
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _lockEnabled = false;
  bool _lockBiometric = false;

  @override
  void initState() {
    super.initState();
    _repository = EmailRepository(widget.database);
    _signatureController.text = widget.account.signature ?? '';
    _loadSettings();
    _loadRules();
    _loadTemplates();
    _loadBlocked();
    _loadStorage();
  }

  @override
  void dispose() {
    _signatureController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    await widget.settings.load();
    if (mounted) {
      setState(() {
        _themeMode = widget.settings.themeMode == ThemeMode.dark;
        _autoSync = widget.settings.autoSync;
        _language = widget.settings.locale?.languageCode ?? 'en';
        _soundEnabled = widget.settings.soundEnabled;
        _vibrationEnabled = widget.settings.vibrationEnabled;
        _lockEnabled = widget.settings.lockEnabled;
        _lockBiometric = widget.settings.lockBiometric;
      });
    }
  }

  Future<void> _loadRules() async {
    final rules = await _repository.getRules(widget.account.id);
    if (mounted) setState(() => _rules = rules);
  }

  Future<void> _loadTemplates() async {
    final templates = await _repository.getTemplates(widget.account.id);
    if (mounted) setState(() => _templates = templates);
  }

  Future<void> _loadBlocked() async {
    final blocked = await _repository.getBlockedSenders(widget.account.id);
    if (mounted) setState(() => _blocked = blocked);
  }

  Future<void> _loadStorage() async {
    final bytes = await _repository.getAttachmentStorageBytes();
    if (mounted) setState(() => _storageBytes = bytes);
  }

  Future<void> _saveSignature() async {
    final updated = widget.account.copyWith(signature: Value(_signatureController.text));
    await _repository.updateAccount(updated);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'signature_saved'))),
      );
    }
  }

  Future<void> _removeAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'remove_account_title')),
        content: Text(AppStrings.t(context, 'remove_account_msg', args: {'email': widget.account.email})),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppStrings.t(context, 'cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'remove')),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repository.deleteAccount(widget.account);
      if (mounted) {
        final remaining = await _repository.getAccounts();
        if (remaining.isEmpty) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => LoginScreen(
                database: widget.database,
                settings: widget.settings,
              ),
            ),
            (route) => false,
          );
        } else {
          Navigator.pop(context);
        }
      }
    }
  }

  Future<void> _addRule() async {
    final nameController = TextEditingController();
    final valueController = TextEditingController();
    String field = 'from';
    String action = 'star';

    await showDialog(
      context: context,        builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(AppStrings.t(context, 'new_rule')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: AppStrings.t(context, 'rule_name')),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: field,
                  decoration: InputDecoration(labelText: AppStrings.t(context, 'match_field')),
                  items: [
                    DropdownMenuItem(value: 'from', child: Text(AppStrings.t(context, 'from'))),
                    DropdownMenuItem(value: 'subject', child: Text(AppStrings.t(context, 'subject'))),
                    DropdownMenuItem(value: 'body', child: Text(AppStrings.t(context, 'body'))),
                  ],
                  onChanged: (v) => setDialogState(() => field = v ?? 'from'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: valueController,
                  decoration: InputDecoration(labelText: AppStrings.t(context, 'contains')),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: action,
                  decoration: InputDecoration(labelText: AppStrings.t(context, 'action')),
                  items: [
                    DropdownMenuItem(value: 'star', child: Text(AppStrings.t(context, 'star'))),
                    DropdownMenuItem(value: 'archive', child: Text(AppStrings.t(context, 'archive'))),
                    DropdownMenuItem(value: 'delete', child: Text(AppStrings.t(context, 'delete'))),
                    DropdownMenuItem(value: 'markRead', child: Text(AppStrings.t(context, 'mark_read'))),
                  ],
                  onChanged: (v) => setDialogState(() => action = v ?? 'star'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppStrings.t(context, 'cancel')),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty &&
                    valueController.text.trim().isNotEmpty) {
                  Navigator.pop(context);
                }
              },
              child: Text(AppStrings.t(context, 'add_rule')),
            ),
          ],
        ),
      ),
    );

    if (nameController.text.trim().isNotEmpty && valueController.text.trim().isNotEmpty) {
      await _repository.addRule(
        EmailRulesCompanion.insert(
          accountId: widget.account.id,
          name: nameController.text.trim(),
          conditionField: field,
          conditionValue: valueController.text.trim(),
          action: action,
        ),
      );
      await _loadRules();
    }
  }

  Future<void> _setupLock() async {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'set_pin_title')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pinController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: InputDecoration(labelText: AppStrings.t(context, 'pin')),
            ),
            TextField(
              controller: confirmController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: InputDecoration(labelText: AppStrings.t(context, 'confirm_pin')),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () {
              final pin = pinController.text.trim();
              final confirm = confirmController.text.trim();
              if (pin.length != 4 || pin != confirm) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppStrings.t(context, 'pin_mismatch'))),
                );
                return;
              }
              Navigator.pop(context, true);
              _setPin(pin);
            },
            child: Text(AppStrings.t(context, 'enable')),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      setState(() => _lockEnabled = true);
    }
  }

  Future<void> _setPin(String pin) async {
    await widget.settings.enableLock(pin);
    if (mounted) {        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'app_lock_enabled'))),
        );
    }
  }

  Future<void> _disableLock() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'disable_lock_title')),
        content: Text(AppStrings.t(context, 'disable_lock_msg')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'disable'), style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.settings.disableLock();
      if (mounted) setState(() => _lockEnabled = false);
    }
  }

  Future<void> _addTemplate() async {
    final nameController = TextEditingController();
    final subjectController = TextEditingController();
    final bodyController = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'new_template')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: AppStrings.t(context, 'template_name')),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: subjectController,
                decoration: InputDecoration(labelText: AppStrings.t(context, 'subject')),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bodyController,
                maxLines: 5,
                decoration: InputDecoration(labelText: AppStrings.t(context, 'body')),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () {
              if (nameController.text.trim().isEmpty || bodyController.text.trim().isEmpty) return;
              Navigator.pop(context, true);
            },
            child: Text(AppStrings.t(context, 'save')),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _repository.addTemplate(
        accountId: widget.account.id,
        name: nameController.text.trim(),
        subject: subjectController.text.trim(),
        body: bodyController.text.trim(),
      );
      await _loadTemplates();
    }
  }

  Future<void> _addBlockedSender() async {
    final controller = TextEditingController();
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'block_sender')),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: AppStrings.t(context, 'block_hint'),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text(AppStrings.t(context, 'block_sender')),
          ),
        ],
      ),
    );
    if (value != null && value.isNotEmpty) {
      await _repository.addBlockedSender(widget.account.id, value);
      await _loadBlocked();
    }
  }

  Future<void> _clearAttachments() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.t(context, 'clear_attachments_title')),
        content: Text(AppStrings.t(context, 'clear_attachments_msg')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppStrings.t(context, 'cancel'))),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppStrings.t(context, 'clear'), style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repository.clearAttachments();
      await _loadStorage();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppStrings.t(context, 'attachments_cleared'))),
        );
      }
    }
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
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
          title: Text(
            AppStrings.t(context, 'settings'),
            style: GoogleFonts.inter(
              color: context.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
        ),
        body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _sectionHeader(AppStrings.t(context, 'account')),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: context.onSurface.withOpacity(0.05),
              child: Text(
                widget.account.email[0].toUpperCase(),
                style: TextStyle(color: context.onSurface),
              ),
            ),
            title: Text(widget.account.name, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            subtitle: Text(widget.account.email, style: GoogleFonts.inter(fontSize: 12)),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: Text(AppStrings.t(context, 'remove_account'), style: const TextStyle(color: Colors.redAccent)),
            onTap: _removeAccount,
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'appearance')),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: Text(AppStrings.t(context, 'dark_mode')),
            value: _themeMode,
            onChanged: (v) async {
              setState(() => _themeMode = v);
              await widget.settings.setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: Text(AppStrings.t(context, 'language')),
            trailing: DropdownButton<String>(
              value: _language,
              underline: const SizedBox.shrink(),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'bn', child: Text('বাংলা')),
              ],
              onChanged: (v) async {
                if (v == null) return;
                setState(() => _language = v);
                await widget.settings.setLocale(v == 'en' ? null : const Locale('bn'));
              },
            ),
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'notifications')),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_active_outlined),
            title: Text(AppStrings.t(context, 'notification_sound')),
            value: _soundEnabled,
            onChanged: (v) async {
              setState(() => _soundEnabled = v);
              await widget.settings.setSoundEnabled(v);
              NotificationService.instance.soundEnabled = v;
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.vibration),
            title: Text(AppStrings.t(context, 'notification_vibration')),
            value: _vibrationEnabled,
            onChanged: (v) async {
              setState(() => _vibrationEnabled = v);
              await widget.settings.setVibrationEnabled(v);
              NotificationService.instance.vibrationEnabled = v;
            },
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'security')),
          SwitchListTile(
            secondary: const Icon(Icons.lock_outline),
            title: Text(AppStrings.t(context, 'app_lock')),
            subtitle: Text(AppStrings.t(context, 'app_lock_subtitle')),
            value: _lockEnabled,
            onChanged: (v) {
              if (v) {
                _setupLock();
              } else {
                _disableLock();
              }
            },
          ),
          if (_lockEnabled)
            SwitchListTile(
              secondary: const Icon(Icons.fingerprint),
              title: Text(AppStrings.t(context, 'biometric_unlock')),
              value: _lockBiometric,
              onChanged: (v) async {
                setState(() => _lockBiometric = v);
                await widget.settings.setLockBiometric(v);
              },
            ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'sync')),
          SwitchListTile(
            secondary: const Icon(Icons.sync_outlined),
            title: Text(AppStrings.t(context, 'auto_sync')),
            value: _autoSync,
            onChanged: (v) async {
              setState(() => _autoSync = v);
              await widget.settings.setAutoSync(v);
            },
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'signature')),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _signatureController,
              maxLines: 4,
              style: GoogleFonts.inter(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'e.g. Best regards,\nShahinur Rahman',
                hintStyle: GoogleFonts.inter(color: context.onSurface26),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: context.onSurface.withOpacity(0.05)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _saveSignature,
                child: Text(AppStrings.t(context, 'save_signature')),
              ),
            ),
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'rules')),
          for (final rule in _rules)
            ListTile(
              leading: const Icon(Icons.rule_outlined),
              title: Text(rule.name, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              subtitle: Text(
                '${rule.conditionField} contains "${rule.conditionValue}" → ${rule.action}',
                style: GoogleFonts.inter(fontSize: 12),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    value: rule.enabled,
                    onChanged: (v) async {
                      await _repository.toggleRule(rule.id, v);
                      await _loadRules();
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete_outline, size: 20, color: context.onSurface38),
                    onPressed: () async {
                      await _repository.deleteRule(rule.id);
                      await _loadRules();
                    },
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addRule,
                icon: const Icon(Icons.add),
                label: Text(AppStrings.t(context, 'add_rule')),
              ),
            ),
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'templates')),
          for (final template in _templates)
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: Text(template.name, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              subtitle: Text(
                template.subject,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(fontSize: 12),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, size: 20, color: Colors.black38),
                onPressed: () async {
                  await _repository.deleteTemplate(template.id);
                  await _loadTemplates();
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addTemplate,
                icon: const Icon(Icons.add),
                label: Text(AppStrings.t(context, 'add_template')),
              ),
            ),
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'blocked_senders')),
          for (final blocked in _blocked)
            ListTile(
              leading: const Icon(Icons.block, color: Colors.orange),
              title: Text(blocked.pattern, style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, size: 20, color: Colors.black38),
                onPressed: () async {
                  await _repository.removeBlockedSender(blocked.id);
                  await _loadBlocked();
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addBlockedSender,
                icon: const Icon(Icons.block),
                label: Text(AppStrings.t(context, 'block_sender_domain')),
              ),
            ),
          ),
          const Divider(),

          _sectionHeader(AppStrings.t(context, 'storage')),
          ListTile(
            leading: const Icon(Icons.sd_storage_outlined),
            title: Text(AppStrings.t(context, 'downloaded_attachments')),
            subtitle: Text(AppStrings.t(context, 'on_device', args: {'size': _formatBytes(_storageBytes)})),
            trailing: IconButton(
              icon: const Icon(Icons.delete_sweep_outlined, color: Colors.redAccent),
              onPressed: _storageBytes > 0 ? _clearAttachments : null,
            ),
          ),
          const SizedBox(height: 32),
        ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: context.onSurface45,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
