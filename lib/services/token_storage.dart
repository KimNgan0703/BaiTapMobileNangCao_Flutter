import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/api_types.dart';

class TokenStorage {
  static const _tokenKey = 'auth_tokens';

  Future<void> saveTokens(Tokens tokens) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, jsonEncode(tokens.toJson()));
  }

  Future<Tokens?> getTokens() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_tokenKey);
    if (raw == null || raw.isEmpty) return null;

    final dynamic decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) return null;

    return Tokens.fromJson(decoded);
  }

  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
