import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'main_screen.dart';

/// 🧭 Aiguilleur : décide quel écran afficher selon l'état de connexion
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // On ÉCOUTE l'état de connexion
    final auth = context.watch<AuthProvider>();

    // Si connecté → HomeScreen, sinon → LoginScreen
    return auth.isLoggedIn ? const MainScreen() : const LoginScreen();
  }
}
