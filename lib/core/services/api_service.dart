import 'package:dio/dio.dart';
import '../env.dart';

class ApiService {
  final Dio _dio;

  ApiService({String? token})
      : _dio = Dio(
          BaseOptions(
            baseUrl: Env.apiBaseUrl,
            // Render free instances can take >30s to wake; keep generous timeouts
            connectTimeout: const Duration(minutes: 2),
            receiveTimeout: const Duration(minutes: 2),
            sendTimeout: const Duration(minutes: 1),
            headers: {
              'Content-Type': 'application/json',
              if (token != null) 'Authorization': 'Bearer $token',
            },
          ),
        ) {
  }
  Dio get client => _dio;
}
