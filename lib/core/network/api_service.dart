import 'package:dio/dio.dart';
import '../storage/secure_storage.dart';
import '../constants/api_constants.dart';

class ApiService {
  late final Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // 🔑 INTERCEPTEUR : s'exécute AVANT chaque requête
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // On récupère le token stocké
          final token = await SecureStorage.getToken();

          // S'il existe, on l'ajoute automatiquement au header
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // On laisse passer la requête
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // Si le token est invalide/expiré (401)
          if (e.response?.statusCode == 401) {
            // On nettoiera le token (déconnexion auto)
            SecureStorage.deleteToken();
          }
          return handler.next(e);
        },
      ),
    );
  }
}
