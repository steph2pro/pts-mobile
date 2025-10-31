// notification_api.dart
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/notification/models/notification_models.dart';
import 'dio_client.dart';

class NotificationApi {
  final DioClient _client = DioClient();

  Future<List<NotificationModel>> getNotifications(String userId) async {
    try {
      final response = await _client.get('/api/v1/users/$userId/notifications');
      return (response.data['notifications'] as List)
          .map((notifJson) => NotificationModel.fromJson(notifJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<NotificationModel>> getNotificationsNonLues(String userId) async {
    try {
      final response = await _client.get(
        '/api/v1/users/$userId/notifications',
        queryParameters: {'unread': 'true'},
      );
      return (response.data['notifications'] as List)
          .map((notifJson) => NotificationModel.fromJson(notifJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<NotificationModel>> getNotificationsAvecPagination(
    String userId, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _client.get(
        '/api/v1/users/$userId/notifications',
        queryParameters: {
          'page': page.toString(),
          'limit': limit.toString(),
        },
      );
      return (response.data['notifications'] as List)
          .map((notifJson) => NotificationModel.fromJson(notifJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> marquerCommeLue(String notificationId) async {
    try {
      await _client.patch('/api/v1/notifications/$notificationId/lu');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> marquerToutesCommeLues(String userId) async {
    try {
      await _client.patch('/api/v1/users/$userId/notifications/mark-all-read');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> supprimerNotification(String notificationId) async {
    try {
      await _client.delete('/api/v1/notifications/$notificationId');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de suppression',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> supprimerToutesNotifications(String userId) async {
    try {
      await _client.delete('/api/v1/users/$userId/notifications');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de suppression',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  // Future<List<Rappel>> getRappels(String userId) async {
  //   try {
  //     final response = await _client.get('/api/v1/users/$userId/rappels');
  //     return (response.data['rappels'] as List)
  //         .map((rappelJson) => Rappel.fromJson(rappelJson))
  //         .toList();
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de récupération',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<List<Rappel>> getRappelsAVenir(String userId) async {
  //   try {
  //     final response = await _client.get('/api/v1/users/$userId/rappels/upcoming');
  //     return (response.data['rappels'] as List)
  //         .map((rappelJson) => Rappel.fromJson(rappelJson))
  //         .toList();
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de récupération',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<Rappel> creerRappel(Rappel rappel) async {
  //   try {
  //     final response = await _client.post(
  //       '/api/v1/rappels',
  //       data: rappel.toJson(),
  //     );
  //     return Rappel.fromJson(response.data['rappel']);
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de création',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<void> supprimerRappel(String rappelId) async {
  //   try {
  //     await _client.delete('/api/v1/rappels/$rappelId');
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de suppression',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<PreferencesNotification> getPreferences(String userId) async {
  //   try {
  //     final response = await _client.get('/api/v1/users/$userId/notification-preferences');
  //     return PreferencesNotification.fromJson(response.data['preferences']);
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de récupération',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<PreferencesNotification> mettreAJourPreferences(
  //   String userId, 
  //   PreferencesNotification preferences,
  // ) async {
  //   try {
  //     final response = await _client.put(
  //       '/api/v1/users/$userId/notification-preferences',
  //       data: preferences.toJson(),
  //     );
  //     return PreferencesNotification.fromJson(response.data['preferences']);
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }

  // Future<StatistiquesNotification> getStatistiques(String userId) async {
  //   try {
  //     final response = await _client.get('/api/v1/users/$userId/notification-stats');
  //     return StatistiquesNotification.fromJson(response.data['stats']);
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de récupération',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }
}