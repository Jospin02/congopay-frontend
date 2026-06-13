import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  // Instance unique du stockage sécurisé
  static const _storage = FlutterSecureStorage();

  // Clé sous laquelle on range le token
  static const _tokenKey = 'auth_token';

  /// Sauvegarde le token JWT
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Récupère le token JWT (null si absent)
  static Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Supprime le token (déconnexion)
  static Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
