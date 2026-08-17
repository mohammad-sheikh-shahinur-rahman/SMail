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
  final _nameController = TextEditingController();
  
  final _secureStorage = SecureStorageService();
  final _imapService = ImapService();
  
  bool _isLoading = false;

  Future<void> _handleConnect() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final server = _imapServerController.text.trim();
    final smtpServer = _smtpServerController.text.trim().isEmpty
        ? server.replaceFirst('imap', 'smtp')
        : _smtpServerController.text.trim();
    final name = _nameController.text.trim();

    if (email.isEmpty || password.isEmpty || server.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t(context, 'fill_all_fields'))),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final success = await _imapService.testConnection(
        email: email,
        password: password,
        server: server,
        port: 993,
      );

      if (success) {
        // 1. Save password securely
        await _secureStorage.saveCredentials(email: email, password: password);

        // 2. Save account info to database
        await widget.database.into(widget.database.accounts).insert(
          AccountsCompanion.insert(
            email: email,
            name: name,
            imapServer: server,
            imapPort: 993,
            smtpServer: smtpServer,
            smtpPort: 465,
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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppStrings.t(context, 'connection_failed'))),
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

              const SizedBox(height: 40),
              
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
