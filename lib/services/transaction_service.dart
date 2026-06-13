import '../core/network/api_service.dart';
import '../core/constants/api_constants.dart';
import '../models/transaction_model.dart';

class TransactionService {
  final ApiService _apiService = ApiService();

  Future<List<TransactionModel>> getHistory() async {
    final response = await _apiService.dio.get(ApiConstants.history);

    // La réponse est une liste de transactions
    final List data = response.data is List
        ? response.data
        : response.data['data'] ?? [];

    return data.map((json) => TransactionModel.fromJson(json)).toList();
  }
}
