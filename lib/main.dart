import 'package:congopay_app/screens/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/transaction_provider.dart';
import 'providers/wallet_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider : permet d'enregistrer PLUSIEURS providers
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),

        // ⬆️ Plus tard on ajoutera d'autres providers ici
      ],
      child: MaterialApp(
        title: 'CongoPay',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme, // ✅ on branche TON thème
        home: const AuthGate(),
      ),
    );
  }
}
