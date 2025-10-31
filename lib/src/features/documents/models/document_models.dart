class Document {
  final String id;
  final String nomFichier;
  final String url;
  final String type;
  final DateTime dateUpload;
  final String proprietaireId;

  Document({
    required this.id,
    required this.nomFichier,
    required this.url,
    required this.type,
    required this.dateUpload,
    required this.proprietaireId,
  });

  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'] ?? '',
      nomFichier: json['nomFichier'] ?? '',
      url: json['url'] ?? '',
      type: json['type'] ?? '',
      dateUpload: DateTime.parse(json['dateUpload'] ?? DateTime.now().toIso8601String()),
      proprietaireId: json['proprietaireId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nomFichier': nomFichier,
      'url': url,
      'type': type,
      'dateUpload': dateUpload.toIso8601String(),
      'proprietaireId': proprietaireId,
    };
  }
}

class FileAttachment {
  final String nom;
  final String url;
  final int taille;

  FileAttachment({
    required this.nom,
    required this.url,
    required this.taille,
  });

  factory FileAttachment.fromJson(Map<String, dynamic> json) {
    return FileAttachment(
      nom: json['nom'] ?? '',
      url: json['url'] ?? '',
      taille: json['taille'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'url': url,
      'taille': taille,
    };
  }
}

class ChecklistItem {
  final String id;
  final String libelle;
  final bool estCoche;

  ChecklistItem({
    required this.id,
    required this.libelle,
    required this.estCoche,
  });

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      id: json['id'] ?? '',
      libelle: json['libelle'] ?? '',
      estCoche: json['estCoche'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libelle': libelle,
      'estCoche': estCoche,
    };
  }
}
