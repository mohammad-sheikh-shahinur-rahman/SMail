import 'package:flutter/material.dart';
import '../security/secure_storage_service.dart';

/// App-wide user preferences persisted in secure storage.
class SettingsService extends ChangeNotifier {
  static const _themeKey = 'settings_theme_mode';
  static const _langKey = 'settings_language';
  static const _syncKey = 'settings_auto_sync';
  static const _soundKey = 'settings_notification_sound';
  static const _vibrationKey = 'settings_notification_vibration';
  static const _lockKey = 'settings_lock_enabled';
  static const _pinKey = 'settings_lock_pin';
  static const _biometricKey = 'settings_lock_biometric';
  static const _blockImagesKey = 'settings_block_remote_images';

  final SecureStorageService _storage;
  ThemeMode _themeMode = ThemeMode.light;
  Locale? _locale;
  bool _autoSync = false;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _lockEnabled = false;
  bool _lockBiometric = false;
  bool _blockRemoteImages = true;

  SettingsService(this._storage);

  ThemeMode get themeMode => _themeMode;
  Locale? get locale => _locale;
  bool get autoSync => _autoSync;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get lockEnabled => _lockEnabled;
  bool get lockBiometric => _lockBiometric;
  bool get blockRemoteImages => _blockRemoteImages;

  /// Loads persisted settings. Call once at startup.
  Future<void> load() async {
    final all = await _storage.readAll();

    final theme = all[_themeKey];
    if (theme != null) {
      _themeMode = theme == 'dark'
          ? ThemeMode.dark
          : theme == 'system'
              ? ThemeMode.system
              : ThemeMode.light;
    }
    final lang = all[_langKey];
    if (lang != null) {
      _locale = Locale(lang);
    }
    final sync = all[_syncKey];
    if (sync != null) {
      _autoSync = sync == 'true';
    }
    final sound = all[_soundKey];
    if (sound != null) {
      _soundEnabled = sound == 'true';
    }
    final vibration = all[_vibrationKey];
    if (vibration != null) {
      _vibrationEnabled = vibration == 'true';
    }
    final lock = all[_lockKey];
    if (lock != null) {
      _lockEnabled = lock == 'true';
    }
    final biometric = all[_biometricKey];
    if (biometric != null) {
      _lockBiometric = biometric == 'true';
    }
    final blockImages = all[_blockImagesKey];
    if (blockImages != null) {
      _blockRemoteImages = blockImages == 'true';
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _storage.write(_themeKey, mode.name);
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    notifyListeners();
    if (locale != null) {
      await _storage.write(_langKey, locale.languageCode);
    } else {
      await _storage.delete(_langKey);
    }
  }

  Future<void> setAutoSync(bool enabled) async {
    _autoSync = enabled;
    notifyListeners();
    await _storage.write(_syncKey, enabled.toString());
  }

  Future<void> setSoundEnabled(bool enabled) async {
    _soundEnabled = enabled;
    notifyListeners();
    await _storage.write(_soundKey, enabled.toString());
  }

  Future<void> setVibrationEnabled(bool enabled) async {
    _vibrationEnabled = enabled;
    notifyListeners();
    await _storage.write(_vibrationKey, enabled.toString());
  }

  /// Enables the app lock with the given numeric PIN.
  Future<void> enableLock(String pin) async {
    _lockEnabled = true;
    notifyListeners();
    await _storage.write(_lockKey, 'true');
    await _storage.write(_pinKey, pin);
  }

  /// Disables the app lock and clears the stored PIN.
  Future<void> disableLock() async {
    _lockEnabled = false;
    _lockBiometric = false;
    notifyListeners();
    await _storage.write(_lockKey, 'false');
    await _storage.write(_biometricKey, 'false');
    await _storage.delete(_pinKey);
  }

  Future<void> setLockBiometric(bool enabled) async {
    _lockBiometric = enabled;
    notifyListeners();
    await _storage.write(_biometricKey, enabled.toString());
  }

  Future<void> setBlockRemoteImages(bool enabled) async {
    _blockRemoteImages = enabled;
    notifyListeners();
    await _storage.write(_blockImagesKey, enabled.toString());
  }

  Future<String?> getPin() => _storage.read(_pinKey);

  Future<void> delete(String key) async {
    await _storage.delete(key);
  }
}
