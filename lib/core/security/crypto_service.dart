import 'dart:convert';
import 'package:cryptography/cryptography.dart';

/// Basic passphrase-based encryption for email bodies (PGP-style).
/// Uses AES-GCM with a key derived from the passphrase via PBKDF2.
class CryptoService {
  static final _cipher = AesGcm.with256bits();

  static const _prefix = 'SMAIL_ENC_v1:';

  /// Encrypts [plain] with [passphrase]. Returns a base64 string with a prefix.
  static Future<String> encrypt(String plain, String passphrase) async {
    final key = await _deriveKey(passphrase);
    final secretBox = await _cipher.encrypt(
      utf8.encode(plain),
      secretKey: key,
      nonce: _cipher.newNonce(),
    );
    final payload = <int>[
      ...secretBox.nonce,
      ...secretBox.cipherText,
      ...secretBox.mac.bytes,
    ];
    return _prefix + base64Encode(payload);
  }

  /// Decrypts a string produced by [encrypt]. Returns null if it fails.
  static Future<String?> decrypt(String cipherText, String passphrase) async {
    try {
      if (!cipherText.startsWith(_prefix)) return null;
      final raw = base64Decode(cipherText.substring(_prefix.length));
      final nonceLength = _cipher.nonceLength;
      final nonce = raw.sublist(0, nonceLength);
      final macLength = _cipher.macAlgorithm.macLength;
      final mac = Mac(raw.sublist(raw.length - macLength));
      final body = raw.sublist(nonceLength, raw.length - macLength);

      final key = await _deriveKey(passphrase);
      final secretBox = SecretBox(
        body,
        nonce: nonce,
        mac: mac,
      );
      final clearText = await _cipher.decrypt(secretBox, secretKey: key);
      return utf8.decode(clearText);
    } catch (e) {
      print('Crypto decrypt error: $e');
      return null;
    }
  }

  static bool isEncrypted(String content) => content.startsWith(_prefix);

  static Future<SecretKey> _deriveKey(String passphrase) async {
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 10000,
      bits: 256,
    );
    return pbkdf2.deriveKeyFromPassword(
      password: passphrase,
      nonce: const [1, 2, 3, 4, 5, 6, 7, 8],
    );
  }
}
