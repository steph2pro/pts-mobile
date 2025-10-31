// dossier_api.dart
import 'package:dio/dio.dart';
import 'package:ptsmobile/src/datasource/api_exception.dart';
import 'package:ptsmobile/src/features/admin/models/admin_models.dart';
import 'package:ptsmobile/src/features/dossiers/models/dossier_models.dart';
import 'dio_client.dart';

class DossierApi {
  final DioClient _client = DioClient();

  Future<Dossier> soumettreDossier(DossierRequest request) async {
    try {
      final response = await _client.post(
        '/api/v1/dossiers',
        data: request.toJson(),
      );
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de soumission',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Dossier>> getDossiersClient(String clientId) async {
    try {
      final response = await _client.get('/api/v1/clients/$clientId/dossiers');
      return (response.data['dossiers'] as List)
          .map((dossierJson) => Dossier.fromJson(dossierJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Dossier>> getDossiersTraiteur(String traiteurId) async {
    try {
      final response = await _client.get('/api/v1/traiteurs/$traiteurId/dossiers');
      return (response.data['dossiers'] as List)
          .map((dossierJson) => Dossier.fromJson(dossierJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Dossier>> getAllDossiers({FilterOptions? filters}) async {
    try {
      final response = await _client.get(
        '/api/v1/admin/dossiers',
        queryParameters: filters?.toJson(),
      );
      return (response.data['dossiers'] as List)
          .map((dossierJson) => Dossier.fromJson(dossierJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Dossier> getDossierById(String dossierId) async {
    try {
      final response = await _client.get('/api/v1/dossiers/$dossierId');
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Dossier> mettreAJourEtape(String dossierId, Etape etape) async {
    try {
      final response = await _client.patch(
        '/api/v1/dossiers/$dossierId/etape',
        data: etape.toJson(),
      );
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Dossier> validerDossier(String dossierId) async {
    try {
      final response = await _client.post('/api/v1/dossiers/$dossierId/valider');
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de validation',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Dossier> affecterTraiteur(String dossierId, String traiteurId) async {
    try {
      final response = await _client.post(
        '/api/v1/dossiers/$dossierId/affecter',
        data: {'traiteur_id': traiteurId},
      );
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'affectation',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<List<Dossier>> getDossiersByStatut(String statut) async {
    try {
      final response = await _client.get(
        '/api/v1/dossiers',
        queryParameters: {'statut': statut},
      );
      return (response.data['dossiers'] as List)
          .map((dossierJson) => Dossier.fromJson(dossierJson))
          .toList();
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur de récupération',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  Future<Dossier> ajouterCommentaire(String dossierId, String commentaire) async {
    try {
      final response = await _client.post(
        '/api/v1/dossiers/$dossierId/commentaires',
        data: {'commentaire': commentaire},
      );
      return Dossier.fromJson(response.data['dossier']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.response?.data?['message'] ?? 'Erreur d\'ajout',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  // Future<List<Activite>> getActivitesDossier(String dossierId) async {
  //   try {
  //     final response = await _client.get('/api/v1/dossiers/$dossierId/activites');
  //     return (response.data['activites'] as List)
  //         .map((activiteJson) => Activite.fromJson(activiteJson))
  //         .toList();
  //   } on DioException catch (e) {
  //     throw ApiException(
  //       message: e.response?.data?['message'] ?? 'Erreur de récupération',
  //       statusCode: e.response?.statusCode ?? 500,
  //     );
  //   }
  // }
}