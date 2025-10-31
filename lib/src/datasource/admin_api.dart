// admin_api.dart
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/admin/models/admin_models.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:ptsmobile/src/features/statistique/models/stats_models.dart';
import '../features/auth/models/auth_models.dart';
import 'dio_client.dart';

class AdminApi {
  final DioClient _client = DioClient();

  Future<List<User>> getUtilisateurs() async {
    try {
      final response = await _client.get('/api/v1/admin/users');
      return (response.data['users'] as List)
          .map((userJson) => User.fromJson(userJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<User> creerUtilisateur(User user) async {
    try {
      final response = await _client.post(
        '/api/v1/admin/users',
        data: user.toJson(),
      );
      return User.fromJson(response.data['user']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de création',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<User> mettreAJourUtilisateur(User user) async {
    try {
      final response = await _client.put(
        '/api/v1/admin/users/${user.id}',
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

  Future<void> supprimerUtilisateur(String userId) async {
    try {
      await _client.delete('/api/v1/admin/users/$userId');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de suppression',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Role>> getRoles() async {
    try {
      final response = await _client.get('/api/v1/admin/roles');
      return (response.data['roles'] as List)
          .map((roleJson) => Role.fromJson(roleJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Statistique> getStatistiques() async {
    try {
      final response = await _client.get('/api/v1/admin/statistics');
      return Statistique.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de statistiques',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Rapport> genererRapport(DateTime debut, DateTime fin) async {
    try {
      final response = await _client.post(
        '/api/v1/admin/reports/generate',
        data: {
          'start_date': debut.toIso8601String(),
          'end_date': fin.toIso8601String(),
        },
      );
      return Rapport.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de génération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}