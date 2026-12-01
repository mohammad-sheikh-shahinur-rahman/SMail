import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_auth/local_auth.dart';
import '../../core/i18n/app_strings.dart';
import '../../core/services/settings_service.dart';
import '../widgets/glass.dart';

/// Full-screen app lock. Shows a PIN pad (with optional biometric unlock)
/// and reveals [child] once the user authenticates.
class LockScreen extends StatefulWidget {
  final SettingsService settings;
  final Widget child;

  const LockScreen({super.key, required this.settings, required this.child});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> with WidgetsBindingObserver {
  final LocalAuthentication _auth = LocalAuthentication();
  final List<String> _digits = [];
  bool _error = false;
  bool _checking = false;

  static const _pinLength = 4;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.settings.lockBiometric) {
      _tryBiometric();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if (mounted) {
        setState(() {
          _checking = false;
          _digits.clear();
        });
      }
    }
  }

  Future<void> _tryBiometric() async {
    try {
      if (await _auth.canCheckBiometrics) {
        final ok = await _auth.authenticate(
          localizedReason: 'Unlock S MAIL to continue',
          biometricOnly: true,
        );
        if (ok && mounted) setState(() => _checking = true);
      }
    } catch (e) {
      print('Biometric error: $e');
    }
  }

  void _onDigit(String digit) {
    if (_checking || _error) {
      setState(() => _error = false);
    }
    if (_digits.length >= _pinLength) return;
    setState(() => _digits.add(digit));
    if (_digits.length == _pinLength) {
      _verify();
    }
  }

  void _onDelete() {
    if (_digits.isEmpty) return;
    setState(() => _digits.removeLast());
  }

  Future<void> _verify() async {
    final pin = _digits.join();
    final stored = await widget.settings.getPin();
    if (stored != null && stored == pin) {
      setState(() => _checking = true);
    } else {
      setState(() {
        _digits.clear();
        _error = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) return widget.child;

    return GlassBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),
              Icon(
                Icons.lock_outline,
                size: 44,
                color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54,
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.t(context, 'app_locked'),
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.t(context, 'enter_pin'),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Theme.of(context).brightness == Brightness.dark ? Colors.white54 : Colors.black45,
                ),
              ),
              const SizedBox(height: 32),
              // PIN dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pinLength, (i) {
                  final filled = i < _digits.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _error
                          ? Colors.redAccent
                          : filled
                              ? const Color(0xFF0A84FF)
                              : Colors.black12,
                    ),
                  );
                }),
              ),
              if (_error) ...[
                const SizedBox(height: 12),
                Text(
                  AppStrings.t(context, 'wrong_pin'),
                  style: GoogleFonts.inter(fontSize: 13, color: Colors.redAccent),
                ),
              ],
              const Spacer(flex: 2),
              if (widget.settings.lockBiometric) ...[
                OutlinedButton.icon(
                  onPressed: _tryBiometric,
                  icon: const Icon(Icons.fingerprint),
                  label: Text(AppStrings.t(context, 'biometric_unlock')),
                ),
                const SizedBox(height: 24),
              ],
              _buildKeypad(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    const keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'del'];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var row = 0; row < 4; row++) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var col = 0; col < 3; col++) _buildKey(keys[row * 3 + col]),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildKey(String key) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Material(
        color: dark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.04),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: key.isEmpty
              ? null
              : () => key == 'del'
                  ? _onDelete()
                  : _onDigit(key),
          child: SizedBox(
            width: 68,
            height: 68,
            child: Center(
              child: key == 'del'
                  ? Icon(
                      Icons.backspace_outlined,
                      color: dark ? Colors.white54 : Colors.black45,
                    )
                  : Text(
                      key,
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: dark ? Colors.white : Colors.black87,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
