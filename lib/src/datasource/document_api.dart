// document_api.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/documents/models/document_models.dart';
import 'dio_client.dart';

class DocumentApi {
  final DioClient _client = DioClient();

  Future<Document> uploadDocument(File file, String dossierId) async {
    try {
      final response = await _client.uploadFile(
        '/api/v1/documents/upload',
        file.path,
        fieldName: 'file',
        formData: {'dossier_id': dossierId},
      );
      return Document.fromJson(response.data['document']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur lors de l\'upload',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<void> deleteDocument(String documentId) async {
    try {
      await _client.delete('/api/v1/documents/$documentId');
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de suppression',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Document>> getDocumentsDossier(String dossierId) async {
    try {
      final response = await _client.get('/api/v1/dossiers/$dossierId/documents');
      return (response.data['documents'] as List)
          .map((docJson) => Document.fromJson(docJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Uint8List> downloadDocument(String documentId) async {
    try {
      final response = await _client.downloadFile('/api/v1/documents/$documentId/download');
      return Uint8List.fromList(response.data!);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de téléchargement',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Document>> searchDocuments(String query, {String? dossierId}) async {
    try {
      final params = {'q': query};
      if (dossierId != null) params['dossier_id'] = dossierId;

      final response = await _client.get(
        '/api/v1/documents/search',
        queryParameters: params,
      );
      
      return (response.data['documents'] as List)
          .map((docJson) => Document.fromJson(docJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de recherche',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Document> updateDocumentMetadata(String documentId, Map<String, dynamic> metadata) async {
    try {
      final response = await _client.patch(
        '/api/v1/documents/$documentId/metadata',
        data: metadata,
      );
      return Document.fromJson(response.data['document']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}