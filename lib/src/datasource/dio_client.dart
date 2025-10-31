// dio_client.dart
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  
  late Dio _dio;
  String _baseUrl = 'https://api.voyageapp.com';
  bool _isRefreshing = false;
  final List<Completer<void>> _refreshCompleters = [];

  DioClient._internal() {
    _initializeDio();
  }

  void _initializeDio() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Intercepteur pour ajouter le token
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _getAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        // Gestion du refresh token sur erreur 401
        if (error.response?.statusCode == 401) {
          try {
            await _refreshToken();
            // Répéter la requête originale avec le nouveau token
            final token = await _getAccessToken();
            error.requestOptions.headers['Authorization'] = 'Bearer $token';
            final response = await _dio.fetch(error.requestOptions);
            return handler.resolve(response);
          } catch (refreshError) {
            await _clearTokens();
            return handler.reject(error);
          }
        }
        return handler.reject(error);
      },
    ));

    // Intercepteur pour les logs (optionnel)
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (log) => print('DIO: $log'),
    ));
  }

  static void initialize({String? baseUrl}) {
    if (baseUrl != null) {
      _instance._baseUrl = baseUrl;
      _instance._initializeDio(); // Re-initialize with new baseUrl
    }
  }

  Dio get dio => _dio;
  String get baseUrl => _baseUrl;

  // Méthodes HTTP principales
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.patch<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  // Upload de fichier
  Future<Response<T>> uploadFile<T>(
    String path,
    String filePath, {
    String fieldName = 'file',
    Map<String, dynamic>? formData,
    Options? options,
  }) async {
    final formDataToSend = FormData.fromMap({
      fieldName: await MultipartFile.fromFile(filePath),
      ...?formData,
    });

    return _dio.post<T>(
      path,
      data: formDataToSend,
      options: options ?? Options(
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      ),
    );
  }

  // Download de fichier
  Future<Response<List<int>>> downloadFile(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.get<List<int>>(
      path,
      queryParameters: queryParameters,
      options: Options(
        responseType: ResponseType.bytes,
      ),
    );
  }

  // Refresh token
  Future<void> _refreshToken() async {
    if (_isRefreshing) {
      return _waitForTokenRefresh();
    }

    _isRefreshing = true;
    final refreshToken = await _getRefreshToken();
    final accessToken = await _getAccessToken();
    final userId = await _getUserId();

    if (refreshToken == null || accessToken == null || userId == null) {
      _isRefreshing = false;
      _completeRefreshCompleters();
      throw Exception('Tokens manquants pour le rafraîchissement');
    }

    try {
      final response = await _dio.post(
        '/api/token/refresh',
        data: {
          'access_token': accessToken,
          'userId': userId,
          'type': 'admin',
        },
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['accessToken'];
        await _saveAccessToken(newAccessToken);
      }
    } catch (e) {
      await _clearTokens();
      rethrow;
    } finally {
      _isRefreshing = false;
      _completeRefreshCompleters();
    }
  }

  Future<void> _waitForTokenRefresh() async {
    final completer = Completer<void>();
    _refreshCompleters.add(completer);
    return completer.future;
  }

  void _completeRefreshCompleters() {
    for (final completer in _refreshCompleters) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    }
    _refreshCompleters.clear();
  }

  // Gestion du stockage
  Future<String?> _getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<String?> _getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('refresh_token');
  }

  Future<String?> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userId');
  }

  Future<void> _saveAccessToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
  }

  Future<void> _clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
    await prefs.remove('userId');
  }

  void dispose() {
    _dio.close();
  }
}