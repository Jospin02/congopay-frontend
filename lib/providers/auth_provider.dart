import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../core/network/api_service.dart';
import '../core/storage/secure_storage.dart';

// On hérite de ChangeNotifier → ça nous donne accès à notifyListeners()
class AuthProvider extends ChangeNotifier {
  // ── État interne ──
  bool _isLoading = false; // Une requête est-elle en cours ?
  bool _isLoggedIn = false; // L'utilisateur est-il connecté ?
  String? _errorMessage; // Message d'erreur éventuel
  Map<String, dynamic>? _user; // Infos de l'utilisateur connecté

  // ── Getters publics (lecture seule depuis l'extérieur) ──
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get user => _user;

  /// Connexion de l'utilisateur
  Future<bool> login(String phoneNumber, String password) async {
    // 1. On passe en mode "chargement" et on prévient l'UI
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); // 📢 → l'UI affiche un spinner

    try {
      // 2. Appel API vers /auth/login
      final response = await ApiService().dio.post(
        ApiConstants.login,
        data: {'phoneNumber': phoneNumber, 'password': password},
      );
      // 3. On récupère le token et les infos user
      final token = response.data['accessToken'];
      _user = response.data['user'];

      // 4. On sauvegarde le token en sécurité
      await SecureStorage.saveToken(token);

      // 5. Connexion réussie !
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners(); // 📢 → l'UI bascule vers l'accueil
      return true;
    } on DioException catch (e) {
      // 🐛 DEBUG : on affiche TOUT
      print('═══════════ ERREUR LOGIN ═══════════');
      print('Type      : ${e.type}');
      print('Message   : ${e.message}');
      print('Status    : ${e.response?.statusCode}');
      print('Data      : ${e.response?.data}');
      print('URL       : ${e.requestOptions.uri}');
      print('═════════════════════════════════════');

      _errorMessage = e.response?.data['message'] ?? 'Erreur de connexion';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    await SecureStorage.deleteToken(); // On supprime le token
    _isLoggedIn = false;
    _user = null;
    notifyListeners(); // 📢 → retour à l'écran de login
  }
}
