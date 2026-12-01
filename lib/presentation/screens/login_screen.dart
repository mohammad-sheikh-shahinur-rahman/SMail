import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/i18n/app_strings.dart';
import '../../core/security/secure_storage_service.dart';
import '../../core/services/settings_service.dart';
import '../../data/local/db/app_database.dart';
import '../../data/remote/imap_service.dart';
import '../widgets/glass.dart';
import 'inbox_screen.dart';

class LoginScreen extends StatefulWidget {
  final AppDatabase database;
  final SettingsService settings;
  const LoginScreen({super.key, required this.database, required this.settings});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _imapServerController = TextEditingController();
  final _smtpServerController = TextEditingController();
  final _imapPortController = TextEditingController(text: '993');
  final _smtpPortController = TextEditingController(text: '465');
  final _nameController = TextEditingController();
  
  final _secureStorage = SecureStorageService();
  final _imapService = ImapService();
  
  bool _isLoading = false;
  bool _useSsl = true;
  bool _showAdvanced = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _imapServerController.dispose();
    _smtpServerController.dispose();
    _imapPortController.dispose();
    _smtpPortController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleConnect() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final server = _imapServerController.text.trim();
    final smtpServer = _smtpServerController.text.trim().isEmpty
        ? server.replaceFirst('imap', 'smtp')
        : _smtpServerController.text.trim();
    final name = _nameController.text.trim();

    final reqImapPort = int.tryParse(_imapPortController.text.trim()) ?? (_useSsl ? 993 : 143);
    final reqSmtpPort = int.tryParse(_smtpPortController.text.trim()) ?? (_useSsl ? 465 : 587);

    if (email.isEmpty || password.isEmpty || server.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'fill_all_fields'))),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final res = await _imapService.testConnection(
        email: email,
        password: password,
        server: server,
        port: reqImapPort,
      );

      if (res.success) {
        // 1. Save password securely
        await _secureStorage.saveCredentials(email: email, password: password);

        // 2. Save account info to database with working server and port
        await widget.database.into(widget.database.accounts).insert(
          AccountsCompanion.insert(
            email: email,
            name: name,
            imapServer: res.workingServer,
            imapPort: res.workingPort,
            smtpServer: smtpServer,
            smtpPort: reqSmtpPort,
          ),
        );

        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => InboxScreen(
                database: widget.database,
                settings: widget.settings,
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          String errorMsg = AppStrings.t(context, 'connection_failed');
          if (res.error != null) {
            if (res.error!.contains('TimeoutException')) {
              errorMsg = 'Connection Timed Out. Please check your email password or cPanel server status.';
            } else if (res.error!.contains('Failed host lookup') || res.error!.contains('SocketException')) {
              errorMsg = 'DNS Lookup Failed. Please check your mobile internet connection.';
            } else {
              errorMsg = 'Connection failed: ${res.error}';
            }
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.redAccent,
              duration: const Duration(seconds: 6),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 60,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'S MAIL',
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.t(context, 'login_subtitle'),
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: context.onSurface54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 40),
              
              _buildLabel(AppStrings.t(context, 'full_name')),
              _buildTextField(_nameController, 'Shahinur Rahman', false),

              const SizedBox(height: 20),
              _buildLabel(AppStrings.t(context, 'email_address')),
              _buildTextField(_emailController, 'you@example.com', false),
              
              const SizedBox(height: 20),
              _buildLabel(AppStrings.t(context, 'password')),
              _buildTextField(_passwordController, '••••••••', true),
              
              const SizedBox(height: 20),
              _buildLabel(AppStrings.t(context, 'imap_server')),
              _buildTextField(_imapServerController, 'mail.example.com', false),

              const SizedBox(height: 20),
              _buildLabel(AppStrings.t(context, 'smtp_server_optional')),
              _buildTextField(_smtpServerController, 'smtp.example.com', false),

              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => setState(() => _showAdvanced = !_showAdvanced),
                icon: Icon(_showAdvanced ? Icons.keyboard_arrow_up : Icons.tune, size: 18, color: const Color(0xFF0A84FF)),
                label: Text(
                  _showAdvanced ? 'Hide Advanced Port Settings' : 'Advanced Port & SSL Settings',
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF0A84FF)),
                ),
              ),
              if (_showAdvanced) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('IMAP Port'),
                          _buildTextField(_imapPortController, '993', false),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('SMTP Port'),
                          _buildTextField(_smtpPortController, '465', false),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Use SSL/TLS Security', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                  value: _useSsl,
                  onChanged: (val) {
                    setState(() {
                      _useSsl = val;
                      _imapPortController.text = val ? '993' : '143';
                      _smtpPortController.text = val ? '465' : '587';
                    });
                  },
                ),
              ],

              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleConnect,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A84FF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading 
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(
                        AppStrings.t(context, 'connect_account'),
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.t(context, 'credentials_encrypted'),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: context.onSurface38,
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: context.onSurface87,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, bool isPassword) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: GoogleFonts.inter(fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(color: context.onSurface26),
        filled: true,
        fillColor: context.isDark ? Colors.white.withOpacity(0.08) : Colors.white.withOpacity(0.55),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.isDark ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.isDark ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0A84FF), width: 1.5),
        ),
      ),
    );
  }
}
