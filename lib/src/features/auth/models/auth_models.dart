class User {
  final String id;
  final String nom;
  final String prenom;
  final String email;
  final String motDePasse;
  final String role;
  final String statut;
  final DateTime dateCreation;

  User({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.motDePasse,
    required this.role,
    required this.statut,
    required this.dateCreation,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      email: json['email'] ?? '',
      motDePasse: json['motDePasse'] ?? '',
      role: json['role'] ?? 'client',
      statut: json['statut'] ?? 'actif',
      dateCreation: DateTime.parse(json['dateCreation'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'motDePasse': motDePasse,
      'role': role,
      'statut': statut,
      'dateCreation': dateCreation.toIso8601String(),
    };
  }
}

class AuthResponse {
  final String accessToken;
  final String refreshToken;
  final User utilisateur;
  final int expiresIn;

  AuthResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.utilisateur,
    required this.expiresIn,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      utilisateur: User.fromJson(json['utilisateur'] ?? {}),
      expiresIn: json['expiresIn'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'utilisateur': utilisateur.toJson(),
      'expiresIn': expiresIn,
    };
  }
}

class LoginRequest {
  final String email;
  final String motDePasse;

  LoginRequest({
    required this.email,
    required this.motDePasse,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) {
    return LoginRequest(
      email: json['email'] ?? '',
      motDePasse: json['motDePasse'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'motDePasse': motDePasse,
    };
  }
}

class RegisterRequest {
  final String nom;
  final String prenom;
  final String email;
  final String motDePasse;
  final String role;

  RegisterRequest({
    required this.nom,
    required this.prenom,
    required this.email,
    required this.motDePasse,
    this.role = 'client',
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) {
    return RegisterRequest(
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      email: json['email'] ?? '',
      motDePasse: json['motDePasse'] ?? '',
      role: json['role'] ?? 'client',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'motDePasse': motDePasse,
      'role': role,
    };
  }
}

class ResetPasswordRequest {
  final String email;

  ResetPasswordRequest({
    required this.email,
  });

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) {
    return ResetPasswordRequest(
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }
}
