class Role {
  final String id;
  final String nom;
  final String description;
  final List<Permission> permissions;

  Role({
    required this.id,
    required this.nom,
    required this.description,
    required this.permissions,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'] ?? '',
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
      permissions: (json['permissions'] as List<dynamic>?)
              ?.map((e) => Permission.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'permissions': permissions.map((e) => e.toJson()).toList(),
    };
  }
}

class Permission {
  final String id;
  final String nom;
  final String description;

  Permission({
    required this.id,
    required this.nom,
    required this.description,
  });

  factory Permission.fromJson(Map<String, dynamic> json) {
    return Permission(
      id: json['id'] ?? '',
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
    };
  }
}

class Configuration {
  final String cle;
  final String valeur;

  Configuration({
    required this.cle,
    required this.valeur,
  });

  factory Configuration.fromJson(Map<String, dynamic> json) {
    return Configuration(
      cle: json['cle'] ?? '',
      valeur: json['valeur'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cle': cle,
      'valeur': valeur,
    };
  }
}

class FilterOptions {
  final String? statut;
  final String? type;
  final DateTime? dateDebut;
  final DateTime? dateFin;

  FilterOptions({
    this.statut,
    this.type,
    this.dateDebut,
    this.dateFin,
  });

  factory FilterOptions.fromJson(Map<String, dynamic> json) {
    return FilterOptions(
      statut: json['statut'],
      type: json['type'],
      dateDebut:
          json['dateDebut'] != null ? DateTime.parse(json['dateDebut']) : null,
      dateFin: json['dateFin'] != null ? DateTime.parse(json['dateFin']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statut': statut,
      'type': type,
      'dateDebut': dateDebut?.toIso8601String(),
      'dateFin': dateFin?.toIso8601String(),
    };
  }
}
