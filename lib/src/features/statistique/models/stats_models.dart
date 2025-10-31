class Statistique {
  final int nbDossiers;
  final double tauxValidation;
  final int nbUtilisateursActifs;
  final int dossiersApprouves;
  final int dossiersEnAttente;
  final double delaiMoyen;

  Statistique({
    required this.nbDossiers,
    required this.tauxValidation,
    required this.nbUtilisateursActifs,
    required this.dossiersApprouves,
    required this.dossiersEnAttente,
    required this.delaiMoyen,
  });

  factory Statistique.fromJson(Map<String, dynamic> json) {
    return Statistique(
      nbDossiers: json['nbDossiers'] ?? 0,
      tauxValidation: (json['tauxValidation'] ?? 0).toDouble(),
      nbUtilisateursActifs: json['nbUtilisateursActifs'] ?? 0,
      dossiersApprouves: json['dossiersApprouves'] ?? 0,
      dossiersEnAttente: json['dossiersEnAttente'] ?? 0,
      delaiMoyen: (json['delaiMoyen'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nbDossiers': nbDossiers,
      'tauxValidation': tauxValidation,
      'nbUtilisateursActifs': nbUtilisateursActifs,
      'dossiersApprouves': dossiersApprouves,
      'dossiersEnAttente': dossiersEnAttente,
      'delaiMoyen': delaiMoyen,
    };
  }
}

class Rapport {
  final String id;
  final String titre;
  final DateTime dateGeneration;
  final Map<String, dynamic> donnees;

  Rapport({
    required this.id,
    required this.titre,
    required this.dateGeneration,
    required this.donnees,
  });

  factory Rapport.fromJson(Map<String, dynamic> json) {
    return Rapport(
      id: json['id'] ?? '',
      titre: json['titre'] ?? '',
      dateGeneration: DateTime.parse(json['dateGeneration'] ?? DateTime.now().toIso8601String()),
      donnees: Map<String, dynamic>.from(json['donnees'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'dateGeneration': dateGeneration.toIso8601String(),
      'donnees': donnees,
    };
  }
}
