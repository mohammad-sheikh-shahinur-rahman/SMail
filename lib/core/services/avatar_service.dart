import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';

/// Resolves avatar image URLs (Gravatar) for a given email address.
class AvatarService {
  static final AvatarService instance = AvatarService._();
  AvatarService._();

  /// Gmail-style avatar background palette.
  static const List<Color> palette = [
    Color(0xFF2196F3), // blue
    Color(0xFFE91E63), // pink
    Color(0xFF9C27B0), // purple
    Color(0xFF3F51B5), // indigo
    Color(0xFF009688), // teal
    Color(0xFF4CAF50), // green
    Color(0xFFFF9800), // orange
    Color(0xFF795548), // brown
    Color(0xFF607D8B), // blue grey
    Color(0xFFF44336), // red
  ];

  /// Deterministic color for a sender, used for initial-letter avatars.
  static Color colorFor(String key) {
    if (key.trim().isEmpty) return palette.first;
    final hash =
        key.toLowerCase().codeUnits.fold<int>(0, (h, c) => (h * 31 + c) & 0x7fffffff);
    return palette[hash % palette.length];
  }

  /// Returns a Gravatar URL for the email, or null for invalid emails.
  String? avatarUrlFor(String email, {int size = 96}) {
    final normalized = email.trim().toLowerCase();
    if (normalized.isEmpty || !normalized.contains('@')) return null;
    final hash = md5.convert(utf8.encode(normalized)).toString();
    return 'https://www.gravatar.com/avatar/$hash?s=$size&d=identicon';
  }

  /// Initial letter avatar (fallback when no Gravatar is available).
  String initialFor(String name, String email) {
    final source = name.isNotEmpty ? name : email;
    if (source.isEmpty) return '?';
    return source.trim()[0].toUpperCase();
  }
}
