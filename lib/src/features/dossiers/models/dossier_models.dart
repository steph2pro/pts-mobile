import '../../documents/models/document_models.dart';

class Dossier {
  final String id;
  final String titre;
  final String type;
  final String statut;
  final DateTime dateCreation;
  final DateTime dateDerniereMaj;
  final String clientId;
  final String traiteurId;
  final String conseillerId;

  Dossier({
    required this.id,
    required this.titre,
    required this.type,
    required this.statut,
    required this.dateCreation,
    required this.dateDerniereMaj,
    required this.clientId,
    required this.traiteurId,
    required this.conseillerId,
  });

  factory Dossier.fromJson(Map<String, dynamic> json) {
    return Dossier(
      id: json['id'] ?? '',
      titre: json['titre'] ?? '',
      type: json['type'] ?? '',
      statut: json['statut'] ?? 'en_attente',
      dateCreation: json['dateCreation'] != null
          ? DateTime.parse(json['dateCreation'])
          : DateTime.now(),
      dateDerniereMaj: json['dateDerniereMaj'] != null
          ? DateTime.parse(json['dateDerniereMaj'])
          : DateTime.now(),
      clientId: json['clientId'] ?? '',
      traiteurId: json['traiteurId'] ?? '',
      conseillerId: json['conseillerId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'type': type,
      'statut': statut,
      'dateCreation': dateCreation.toIso8601String(),
      'dateDerniereMaj': dateDerniereMaj.toIso8601String(),
      'clientId': clientId,
      'traiteurId': traiteurId,
      'conseillerId': conseillerId,
    };
  }
}

class DossierRequest {
  final String titre;
  final String type;
  final List<Document> documents;

  DossierRequest({
    required this.titre,
    required this.type,
    required this.documents,
  });

  factory DossierRequest.fromJson(Map<String, dynamic> json) {
    return DossierRequest(
      titre: json['titre'] ?? '',
      type: json['type'] ?? '',
      documents: (json['documents'] as List<dynamic>?)
              ?.map((doc) => Document.fromJson(doc))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'type': type,
      'documents': documents.map((e) => e.toJson()).toList(),
    };
  }
}

class Etape {
  final String id;
  final String nom;
  final String description;
  final String statut;
  final DateTime dateDebut;
  final DateTime dateFin;

  Etape({
    required this.id,
    required this.nom,
    required this.description,
    required this.statut,
    required this.dateDebut,
    required this.dateFin,
  });

  factory Etape.fromJson(Map<String, dynamic> json) {
    return Etape(
      id: json['id'] ?? '',
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
      statut: json['statut'] ?? 'non_commence',
      dateDebut: json['dateDebut'] != null
          ? DateTime.parse(json['dateDebut'])
          : DateTime.now(),
      dateFin:
          json['dateFin'] != null ? DateTime.parse(json['dateFin']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'statut': statut,
      'dateDebut': dateDebut.toIso8601String(),
      'dateFin': dateFin.toIso8601String(),
    };
  }
}
