import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Save email credentials
  Future<void> saveCredentials({
    required String email,
    required String password,
  }) async {
    await _storage.write(key: 'pass_$email', value: password);
  }

  // Get email credentials
  Future<String?> getPassword(String email) async {
    return await _storage.read(key: 'pass_$email');
  }

  // Delete credentials
  Future<void> deleteCredentials(String email) async {
    await _storage.delete(key: 'pass_$email');
  }

  // Delete any key
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  // Save generic settings or tokens
  Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  Future<Map<String, String>> readAll() async {
    return await _storage.readAll();
  }
}
