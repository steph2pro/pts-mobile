// auth_api.dart
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dio_client.dart';

class AuthApi {
  final DioClient _client = DioClient();

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _client.post(
        '/api/v1/auth/login',
        data: request.toJson(),
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      // Sauvegarde automatique des tokens
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', authResponse.accessToken);
      await prefs.setString('refresh_token', authResponse.refreshToken);
      await prefs.setString('userId', authResponse.utilisateur.id);

      return authResponse;
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de connexion',
        statusCode: e.response?.statusCode ?? 500,
        error: e.response?.data?['error'],
      );
    }
  }

  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _client.post(
        '/api/v1/auth/register',
        data: request.toJson(),
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', authResponse.accessToken);
      await prefs.setString('refresh_token', authResponse.refreshToken);
      await prefs.setString('userId', authResponse.utilisateur.id);

      return authResponse;
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'inscription',
        statusCode: e.response?.statusCode ?? 500,
        error: e.response?.data?['error'],
      );
    }
  }

  Future<void> resetPassword(ResetPasswordRequest request) async {
    try {
      await _client.post(
        '/api/v1/auth/reset-password',
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de réinitialisation',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _client.post(
        '/api/v1/auth/forgot-password',
        data: {'email': email},
      );
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'envoi',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> logout() async {
    try {
      await _client.post('/api/v1/auth/logout');
    } on DioException catch (e) {
      // Log l'erreur mais continue la déconnexion locale
      print('Erreur logout API: ${e.message}');
    } finally {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      await prefs.remove('refresh_token');
      await prefs.remove('userId');
    }
  }

  Future<User> getProfile() async {
    try {
      final response = await _client.get('/api/v1/auth/profile');
      return User.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de profil',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<User> updateProfile(User user) async {
    try {
      final response = await _client.put(
        '/api/v1/auth/profile',
        data: user.toJson(),
      );
      return User.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<User> updateProfilePicture(String imagePath) async {
    try {
      final response = await _client.uploadFile(
        '/api/v1/auth/profile/picture',
        imagePath,
        fieldName: 'avatar',
      );
      return User.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'upload',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<bool> verifyToken() async {
    try {
      await _client.get('/api/v1/auth/verify');
      return true;
    } on DioException {
      return false;
    }
  }
}