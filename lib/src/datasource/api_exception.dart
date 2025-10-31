// api_exception.dart
import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int statusCode;
  final String? error;
  final String? code;
  final dynamic data;
  final String? path;
  final DateTime timestamp;

  ApiException({
    required this.message,
    required this.statusCode,
    this.error,
    this.code,
    this.data,
    this.path,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  // Constructeur à partir d'une DioException
  factory ApiException.fromDioException(DioException dioError) {
    final response = dioError.response;
    final responseData = response?.data;

    String message = 'Une erreur est survenue';
    int statusCode = response?.statusCode ?? 500;

    // Extraction du message d'erreur selon le format de réponse
    if (responseData is Map<String, dynamic>) {
      message = responseData['message'] ??
                responseData['error'] ??
                responseData['detail'] ??
                _getDefaultMessage(statusCode);
      
      // Gestion des erreurs de validation
      if (responseData['errors'] != null) {
        final errors = responseData['errors'];
        if (errors is Map<String, dynamic>) {
          final errorMessages = errors.values
              .whereType<List>()
              .expand((list) => list)
              .whereType<String>()
              .toList();
          
          if (errorMessages.isNotEmpty) {
            message = errorMessages.join(', ');
          }
        }
      }
    } else if (responseData is String) {
      message = responseData.isNotEmpty ? responseData : _getDefaultMessage(statusCode);
    } else {
      message = _getDefaultMessage(statusCode);
    }

    return ApiException(
      message: message,
      statusCode: statusCode,
      error: responseData is Map ? responseData['error'] : null,
      code: responseData is Map ? responseData['code'] : null,
      data: responseData,
      path: dioError.requestOptions.path,
    );
  }

  // Messages par défaut selon le code HTTP
  static String _getDefaultMessage(int statusCode) {
    switch (statusCode) {
      case 400:
        return 'Requête invalide';
      case 401:
        return 'Non authentifié';
      case 403:
        return 'Accès refusé';
      case 404:
        return 'Ressource non trouvée';
      case 405:
        return 'Méthode non autorisée';
      case 408:
        return 'Délai d\'attente dépassé';
      case 409:
        return 'Conflit de données';
      case 422:
        return 'Données de requête invalides';
      case 429:
        return 'Trop de requêtes';
      case 500:
        return 'Erreur interne du serveur';
      case 502:
        return 'Mauvaise passerelle';
      case 503:
        return 'Service indisponible';
      case 504:
        return 'Délai de réponse dépassé';
      default:
        return 'Erreur inconnue';
    }
  }

  // Vérifie le type d'erreur
  bool get isBadRequest => statusCode == 400;
  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isMethodNotAllowed => statusCode == 405;
  bool get isTimeout => statusCode == 408;
  bool get isConflict => statusCode == 409;
  bool get isUnprocessableEntity => statusCode == 422;
  bool get isTooManyRequests => statusCode == 429;
  bool get isServerError => statusCode >= 500 && statusCode < 600;
  bool get isNetworkError => statusCode == 0; // Pas de réponse du serveur

  // Vérifie si c'est une erreur client (4xx)
  bool get isClientError => statusCode >= 400 && statusCode < 500;

  // Vérifie si c'est une erreur de validation
  bool get isValidationError => statusCode == 422;

  // Vérifie si l'erreur est due à un problème de réseau
  bool get isConnectionError {
    return statusCode == 0 || 
           message.toLowerCase().contains('connection') ||
           message.toLowerCase().contains('network') ||
           message.toLowerCase().contains('timeout');
  }

  // Obtient les erreurs de validation détaillées
  List<String> get validationErrors {
    if (data is Map<String, dynamic> && data['errors'] is Map<String, dynamic>) {
      final errors = data['errors'] as Map<String, dynamic>;
      return errors.entries
          .expand((entry) {
            if (entry.value is List) {
              return (entry.value as List).whereType<String>();
            }
            return [entry.value.toString()];
          })
          .toList();
    }
    return [];
  }

  // Obtient le champ spécifique d'erreur de validation
  List<String>? getValidationErrorsForField(String fieldName) {
    if (data is Map<String, dynamic> && data['errors'] is Map<String, dynamic>) {
      final errors = data['errors'] as Map<String, dynamic>;
      final fieldErrors = errors[fieldName];
      if (fieldErrors is List) {
        return fieldErrors.whereType<String>().toList();
      }
    }
    return null;
  }

  // Copie avec modifications
  ApiException copyWith({
    String? message,
    int? statusCode,
    String? error,
    String? code,
    dynamic data,
    String? path,
    DateTime? timestamp,
  }) {
    return ApiException(
      message: message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      error: error ?? this.error,
      code: code ?? this.code,
      data: data ?? this.data,
      path: path ?? this.path,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  // Conversion en Map pour le logging
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'statusCode': statusCode,
      'error': error,
      'code': code,
      'path': path,
      'timestamp': timestamp.toIso8601String(),
      'data': data,
    };
  }

  // Pour l'affichage dans les logs
  @override
  String toString() {
    final buffer = StringBuffer('ApiException: $message (Status: $statusCode)');
    
    if (error != null) {
      buffer.write(', Error: $error');
    }
    
    if (code != null) {
      buffer.write(', Code: $code');
    }
    
    if (path != null) {
      buffer.write(', Path: $path');
    }
    
    if (validationErrors.isNotEmpty) {
      buffer.write(', Validation Errors: ${validationErrors.join(', ')}');
    }
    
    return buffer.toString();
  }

  // Pour l'affichage utilisateur
  String toUserString() {
    if (isUnauthorized) {
      return 'Session expirée. Veuillez vous reconnecter.';
    }
    
    if (isForbidden) {
      return 'Vous n\'avez pas les permissions nécessaires.';
    }
    
    if (isNotFound) {
      return 'La ressource demandée n\'existe pas.';
    }
    
    if (isConnectionError) {
      return 'Problème de connexion. Vérifiez votre internet.';
    }
    
    if (isServerError) {
      return 'Problème technique. Veuillez réessayer plus tard.';
    }
    
    if (validationErrors.isNotEmpty) {
      return validationErrors.join('\n');
    }
    
    return message;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is ApiException &&
        other.message == message &&
        other.statusCode == statusCode &&
        other.error == error &&
        other.code == code &&
        other.path == path;
  }

  @override
  int get hashCode {
    return Object.hash(message, statusCode, error, code, path);
  }
}

// Extension pour DioException pour faciliter la conversion
extension DioExceptionExtension on DioException {
  ApiException toApiException() {
    return ApiException.fromDioException(this);
  }
}

// Classe pour les erreurs de validation spécifiques
class ValidationException extends ApiException {
  final Map<String, List<String>> fieldErrors;

  ValidationException({
    required this.fieldErrors,
    String? message,
    dynamic data,
    DateTime? timestamp,
  }) : super(
          message: message ?? 'Erreur de validation',
          statusCode: 422,
          data: data,
          timestamp: timestamp,
        );

  factory ValidationException.fromApiException(ApiException exception) {
    final fieldErrors = <String, List<String>>{};
    
    if (exception.data is Map<String, dynamic> && 
        exception.data['errors'] is Map<String, dynamic>) {
      
      final errors = exception.data['errors'] as Map<String, dynamic>;
      
      for (final entry in errors.entries) {
        if (entry.value is List) {
          fieldErrors[entry.key] = 
              (entry.value as List).whereType<String>().toList();
        } else {
          fieldErrors[entry.key] = [entry.value.toString()];
        }
      }
    }
    
    return ValidationException(
      fieldErrors: fieldErrors,
      message: exception.message,
      data: exception.data,
      timestamp: exception.timestamp,
    );
  }

  @override
  List<String> get validationErrors {
    return fieldErrors.values.expand((errors) => errors).toList();
  }

  bool hasErrorForField(String fieldName) {
    return fieldErrors.containsKey(fieldName) && 
           fieldErrors[fieldName]!.isNotEmpty;
  }

  List<String>? getErrorsForField(String fieldName) {
    return fieldErrors[fieldName];
  }

  String? getFirstErrorForField(String fieldName) {
    final errors = fieldErrors[fieldName];
    return errors?.isNotEmpty == true ? errors!.first : null;
  }

  @override
  String toString() {
    return 'ValidationException: $message (Fields: ${fieldErrors.keys.join(', ')})';
  }
}