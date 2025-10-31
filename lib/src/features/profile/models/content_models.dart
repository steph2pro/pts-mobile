class Service {
  final String id;
  final String titre;
  final String description;
  final String icone;

  Service({
    required this.id,
    required this.titre,
    required this.description,
    required this.icone,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] ?? '',
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      icone: json['icone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'description': description,
      'icone': icone,
    };
  }
}

class Testimonial {
  final String id;
  final String auteur;
  final String contenu;
  final int note;

  Testimonial({
    required this.id,
    required this.auteur,
    required this.contenu,
    required this.note,
  });

  factory Testimonial.fromJson(Map<String, dynamic> json) {
    return Testimonial(
      id: json['id'] ?? '',
      auteur: json['auteur'] ?? '',
      contenu: json['contenu'] ?? '',
      note: json['note'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auteur': auteur,
      'contenu': contenu,
      'note': note,
    };
  }
}

class ContactForm {
  final String nom;
  final String email;
  final String message;

  ContactForm({
    required this.nom,
    required this.email,
    required this.message,
  });

  factory ContactForm.fromJson(Map<String, dynamic> json) {
    return ContactForm(
      nom: json['nom'] ?? '',
      email: json['email'] ?? '',
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'email': email,
      'message': message,
    };
  }
}

class FAQ {
  final String id;
  final String question;
  final String reponse;
  final String categorie;

  FAQ({
    required this.id,
    required this.question,
    required this.reponse,
    required this.categorie,
  });

  factory FAQ.fromJson(Map<String, dynamic> json) {
    return FAQ(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      reponse: json['reponse'] ?? '',
      categorie: json['categorie'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'reponse': reponse,
      'categorie': categorie,
    };
  }
}
// features/profile/models/content_models.dart
class ServiceDetail {
  final String id;
  final String titre;
  final String description;
  final String icone;
  final String imageUrl;
  final List<String> caracteristiques;
  final List<ServiceEtape> etapes;
  final List<ServiceTarif> tarifs;
  final List<String> technologies;
  final String dureeMoyenne;
  final String delaiLivraison;
  final List<ServiceAvantage> avantages;
  final List<FAQ> faqSpecifique;

  ServiceDetail({
    required this.id,
    required this.titre,
    required this.description,
    required this.icone,
    required this.imageUrl,
    required this.caracteristiques,
    required this.etapes,
    required this.tarifs,
    required this.technologies,
    required this.dureeMoyenne,
    required this.delaiLivraison,
    required this.avantages,
    required this.faqSpecifique,
  });

  factory ServiceDetail.fromJson(Map<String, dynamic> json) {
    return ServiceDetail(
      id: json['id'] ?? '',
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      icone: json['icone'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      caracteristiques: List<String>.from(json['caracteristiques'] ?? []),
      etapes: List<ServiceEtape>.from(
          (json['etapes'] ?? []).map((x) => ServiceEtape.fromJson(x))),
      tarifs: List<ServiceTarif>.from(
          (json['tarifs'] ?? []).map((x) => ServiceTarif.fromJson(x))),
      technologies: List<String>.from(json['technologies'] ?? []),
      dureeMoyenne: json['dureeMoyenne'] ?? '',
      delaiLivraison: json['delaiLivraison'] ?? '',
      avantages: List<ServiceAvantage>.from(
          (json['avantages'] ?? []).map((x) => ServiceAvantage.fromJson(x))),
      faqSpecifique: List<FAQ>.from(
          (json['faqSpecifique'] ?? []).map((x) => FAQ.fromJson(x))),
    );
  }
}

class ServiceEtape {
  final int numero;
  final String titre;
  final String description;
  final String duree;

  ServiceEtape({
    required this.numero,
    required this.titre,
    required this.description,
    required this.duree,
  });

  factory ServiceEtape.fromJson(Map<String, dynamic> json) {
    return ServiceEtape(
      numero: json['numero'] ?? 0,
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      duree: json['duree'] ?? '',
    );
  }
}

class ServiceTarif {
  final String package;
  final double prix;
  final String periode;
  final List<String> inclusions;
  final bool populaire;

  ServiceTarif({
    required this.package,
    required this.prix,
    required this.periode,
    required this.inclusions,
    this.populaire = false,
  });

  factory ServiceTarif.fromJson(Map<String, dynamic> json) {
    return ServiceTarif(
      package: json['package'] ?? '',
      prix: (json['prix'] ?? 0).toDouble(),
      periode: json['periode'] ?? '',
      inclusions: List<String>.from(json['inclusions'] ?? []),
      populaire: json['populaire'] ?? false,
    );
  }
}

class ServiceAvantage {
  final String titre;
  final String description;
  final String icone;

  ServiceAvantage({
    required this.titre,
    required this.description,
    required this.icone,
  });

  factory ServiceAvantage.fromJson(Map<String, dynamic> json) {
    return ServiceAvantage(
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      icone: json['icone'] ?? '',
    );
  }
}
