// message_api.dart
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/messagerie/models/message_models.dart';
import 'dio_client.dart';

class MessageApi {
  final DioClient _client = DioClient();

  Future<List<Conversation>> getConversations(String userId) async {
    try {
      final response = await _client.get('/api/v1/users/$userId/conversations');
      return (response.data['conversations'] as List)
          .map((convJson) => Conversation.fromJson(convJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Conversation>> getConversationsAvecNonLus(String userId) async {
    try {
      final response = await _client.get(
        '/api/v1/users/$userId/conversations',
        queryParameters: {'unread': 'true'},
      );
      return (response.data['conversations'] as List)
          .map((convJson) => Conversation.fromJson(convJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Message>> getMessages(String conversationId) async {
    try {
      final response = await _client.get('/api/v1/conversations/$conversationId/messages');
      return (response.data['messages'] as List)
          .map((messageJson) => Message.fromJson(messageJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Message>> getMessagesAvecPagination(
    String conversationId, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _client.get(
        '/api/v1/conversations/$conversationId/messages',
        queryParameters: {
          'page': page.toString(),
          'limit': limit.toString(),
        },
      );
      return (response.data['messages'] as List)
          .map((messageJson) => Message.fromJson(messageJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Message> envoyerMessage(Message message) async {
    try {
      final response = await _client.post(
        '/api/v1/messages',
        data: message.toJson(),
      );
      return Message.fromJson(response.data['message']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'envoi',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Message> envoyerMessageAvecFichier(
    String conversationId, 
    String contenu, {
    File? fichier,
  }) async {
    try {
      // if (fichier != null) {
        final response = await _client.uploadFile(
          '/api/v1/messages/with-file',
          fichier!.path,
          fieldName: 'file',
          formData: {
            'conversation_id': conversationId,
            'contenu': contenu,
          },
        );
        return Message.fromJson(response.data['message']);
      // } else {
      //   return envoyerMessage(
      //     Message(
      //     conversationId: conversationId,
      //     contenu: contenu,
      //     type: MessageType.text,
      //   ));
      // }
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'envoi',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> marquerCommeLu(String messageId) async {
    try {
      await _client.patch('/api/v1/messages/$messageId/lu');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> marquerConversationCommeLue(String conversationId) async {
    try {
      await _client.patch('/api/v1/conversations/$conversationId/lu');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Conversation> creerConversation(List<String> participantsIds) async {
    try {
      final response = await _client.post(
        '/api/v1/conversations',
        data: {'participants': participantsIds},
      );
      return Conversation.fromJson(response.data['conversation']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de création',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Message>> rechercherMessages(String query, {String? conversationId}) async {
    try {
      final params = {'q': query};
      if (conversationId != null) params['conversation_id'] = conversationId;

      final response = await _client.get(
        '/api/v1/messages/search',
        queryParameters: params,
      );
      
      return (response.data['messages'] as List)
          .map((messageJson) => Message.fromJson(messageJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de recherche',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}