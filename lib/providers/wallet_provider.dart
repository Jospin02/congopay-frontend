import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../core/network/api_service.dart';

class WalletProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  double _balance = 0;
  String _currency = 'CDF';
  String? _walletNumber;

  // Getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get balance => _balance;
  String get currency => _currency;
  String? get walletNumber => _walletNumber;

  /// Récupère le solde du wallet de l'utilisateur connecté
  Future<void> fetchWallet() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService().dio.get(ApiConstants.walletMe);

      // ⚠️ balance arrive en STRING → on convertit en double
      _balance = double.parse(response.data['balance'].toString());
      _currency = response.data['currency'] ?? 'CDF';
      _walletNumber = response.data['walletNumber'];

      _isLoading = false;
      notifyListeners();
    } on DioException catch (e) {
      print('═══════════ ERREUR WALLET ═══════════');
      print('Status : ${e.response?.statusCode}');
      print('Data   : ${e.response?.data}');
      print('═════════════════════════════════════');

      _errorMessage = e.response?.data['message'] ?? 'Erreur de chargement';
      _isLoading = false;
      notifyListeners();
    }
  }
}
