// features/profile/logic/profile_provider.dart
import 'package:flutter/foundation.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';

class ProfileProvider with ChangeNotifier {
  User? _currentUser;
  List<Service> _services = [];
  List<Testimonial> _testimonials = [];
  List<FAQ> _faqs = [];
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters
  User? get currentUser => _currentUser;
  List<Service> get services => _services;
  List<Testimonial> get testimonials => _testimonials;
  List<FAQ> get faqs => _faqs;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Initialisation avec données adaptées aux services digitaux
  ProfileProvider() {
    _initializeFakeData();
  }

  void _initializeFakeData() {
    // Données utilisateur fictives pour un entrepreneur digital
    _currentUser = User(
      id: '1',
      nom: 'KEITA',
      prenom: 'Mohamed',
      email: 'mohamed.keita@entreprise.com',
      motDePasse: '',
      role: 'client_entreprise',
      statut: 'actif',
      dateCreation: DateTime.now().subtract(const Duration(days: 180)),
    );

    // Services digitaux et informatiques
    _services = [
      Service(
        id: '1',
        titre: 'Développement Web',
        description: 'Sites vitrines, e-commerce et applications web sur mesure avec technologies modernes',
        icone: '🌐',
      ),
      Service(
        id: '2',
        titre: 'Applications Mobile',
        description: 'Apps iOS et Android natives et cross-platform pour étendre votre présence digitale',
        icone: '📱',
      ),
      Service(
        id: '3',
        titre: 'Maintenance Informatique',
        description: 'Support technique, dépannage et maintenance préventive pour tous vos équipements',
        icone: '🔧',
      ),
      Service(
        id: '4',
        titre: 'Cybersécurité',
        description: 'Audit de sécurité, protection des données et formation anti-phishing pour votre entreprise',
        icone: '🛡️',
      ),
      Service(
        id: '5',
        titre: 'Réseaux & Infogérance',
        description: 'Gestion de votre infrastructure réseau et supervision 24/7 de vos systèmes',
        icone: '📡',
      ),
      Service(
        id: '6',
        titre: 'Création d\'Entreprise',
        description: 'Accompagnement juridique et digital pour le lancement de votre startup ou PME',
        icone: '🚀',
      ),
      Service(
        id: '7',
        titre: 'SEO & SEA',
        description: 'Référencement naturel et campagnes publicitaires pour booster votre visibilité en ligne',
        icone: '📈',
      ),
      Service(
        id: '8',
        titre: 'Gestion Numérique',
        description: 'Solutions CRM, ERP et automatisation pour optimiser votre gestion d\'entreprise',
        icone: '💼',
      ),

      Service(
        id: '9',
        titre: 'Évaluation Éligibilité',
        description: 'Analyse gratuite de votre profil pour déterminer les programmes d\'immigration adaptés',
        icone: '📊',
      ),
      Service(
        id: '10',
        titre: 'Dossier d\'Immigration',
        description: 'Préparation complète de votre dossier avec nos experts certifiés',
        icone: '📁',
      ),
      Service(
        id: '11',
        titre: 'Consultation Juridique',
        description: 'Conseils personnalisés avec nos avocats spécialisés en immigration',
        icone: '⚖️',
      ),
      Service(
        id: '13',
        titre: 'Suivi de Dossier',
        description: 'Monitoring en temps réel de l\'avancement de votre demande',
        icone: '🔄',
      ),
    ];

    // Témoignages clients services digitaux
    _testimonials = [
      Testimonial(
        id: '1',
        auteur: 'Aïcha DIALLO - CEO ShopAfrika',
        contenu: 'MPE Digital a développé notre plateforme e-commerce qui a augmenté nos ventes de 300% en 6 mois. Expertise remarquable !',
        note: 5,
      ),
      Testimonial(
        id: '2',
        auteur: 'Jean TRAORE - Gérant TechSolutions',
        contenu: 'Leur service d\'infogérance nous a permis de réduire nos temps d\'arrêt de 80%. Une équipe réactive et compétente.',
        note: 5,
      ),
      Testimonial(
        id: '3',
        auteur: 'Sarah KONE - Startup AgroTech',
        contenu: 'Accompagnement complet de la création juridique au développement de notre app mobile. Un partenaire de confiance.',
        note: 4,
      ),
      Testimonial(
        id: '4',
        auteur: 'Oumar SOW - Directeur Financier',
        contenu: 'La solution de gestion numérique a révolutionné notre comptabilité. Gain de temps et réduction d\'erreurs significatives.',
        note: 5,
      ),
      Testimonial(
        id: '5',
        auteur: 'Fatou BAH - E-commerce Beauté',
        contenu: 'Grâce à leur stratégie SEO, notre site est maintenant en première page Google. Trafic multiplié par 5 !',
        note: 5,
      ),

      Testimonial(
        id: '6',
        auteur: 'Jean KOFFI',
        contenu: 'MPE Digital Solution a rendu mon processus d\'immigration au Canada incroyablement fluide. Mon dossier a été approuvé en seulement 4 mois !',
        note: 5,
      ),
      Testimonial(
        id: '7',
        auteur: 'Aïcha DIALLO',
        contenu: 'L\'équipe m\'a accompagnée pas à pas pour mon visa étudiant. Professionnalisme et expertise remarquables.',
        note: 5,
      ),
      Testimonial(
        id: '8',
        auteur: 'Mohamed SOW',
        contenu: 'Non seulement ils ont géré mon immigration, mais ils ont aussi développé mon site e-commerce. Une équipe polyvalente et compétente !',
        note: 4,
      ),

    ];

    // FAQ spécialisée services digitaux
    _faqs = [
      
      FAQ(
        id: '21',
        question: 'Quels documents dois-je préparer pour mon dossier ?',
        reponse: 'Les documents requis dépendent du programme : passeport valide, diplômes, relevés de notes, preuves financières, tests de langue. Notre application génère une checklist personnalisée.',
        categorie: 'Documents',
      ),
      FAQ(
        id: '2',
        question: 'Proposez-vous des solutions digitales pour les entreprises ?',
        reponse: 'Oui ! Nous développons des applications mobiles, sites web, systèmes de gestion et solutions e-commerce sur mesure pour accompagner la digitalisation des entreprises.',
        categorie: 'Services Digitaux',
      ),
      FAQ(
        id: '3',
        question: 'Quels langages utilisez-vous pour le développement web ?',
        reponse: 'Nous utilisons les technologies modernes : React, Angular, Vue.js pour le frontend, et Node.js, Python Django, PHP Laravel pour le backend. Base de données MySQL, PostgreSQL et MongoDB.',
        categorie: 'Développement Web',
      ),
      FAQ(
        id: '4',
        question: 'Proposez-vous des solutions de cybersécurité pour les PME ?',
        reponse: 'Oui ! Nous offrons des audits de sécurité, protection contre les ransomwares, formation des employés, sauvegarde cloud sécurisée et monitoring 24/7 adaptés aux budgets PME.',
        categorie: 'Cybersécurité',
      ),
      FAQ(
        id: '5',
        question: 'Quelle est la différence entre applications natives et cross-platform ?',
        reponse: 'Natives : meilleures performances (Swift/Kotlin). Cross-platform : développement unique pour iOS/Android (Flutter/React Native). Nous conseillons selon vos besoins et budget.',
        categorie: 'Applications Mobile',
      ),
      FAQ(
        id: '6',
        question: 'Combien de temps pour développer un site e-commerce ?',
        reponse: 'En moyenne 4-8 semaines selon la complexité : catalogue produits, paiement en ligne, gestion de stock, interface admin. Nous livrons par itérations pour validation client.',
        categorie: 'Développement Web',
      ),
      FAQ(
        id: '7',
        question: 'Quels services inclut votre infogérance ?',
        reponse: 'Surveillance 24/7, sauvegardes automatiques, mises à jour de sécurité, support technique, reporting mensuel et intervention rapide en cas d\'incident.',
        categorie: 'Infogérance',
      ),
      FAQ(
        id: '8',
        question: 'Comment optimisez-vous le référencement SEO ?',
        reponse: 'Audit technique, optimisation contenu, netlinking, vitesse de chargement, mobile-first, et stratégie de contenu sur 6 mois avec reporting transparent.',
        categorie: 'SEO & SEA',
      ),
      FAQ(
        id: '9',
        question: 'Proposez-vous des formations à la gestion numérique ?',
        reponse: 'Oui, nous formons vos équipes aux outils CRM, ERP, automatisation marketing et analytics pour une autonomie complète.',
        categorie: 'Gestion Numérique',
      ),
      FAQ(
        id: '10',
        question: 'Quel accompagnement pour la création d\'entreprise ?',
        reponse: 'Étude de marché, business plan, formalités juridiques, branding digital, site vitrine et stratégie de lancement sur les réseaux sociaux.',
        categorie: 'Création d\'Entreprise',
      ),
      FAQ(
        id: '11',
        question: 'Assurez-vous la maintenance des applications développées ?',
        reponse: 'Oui, nous proposons des contrats de maintenance incluant corrections de bugs, mises à jour de sécurité, évolution des fonctionnalités et support technique.',
        categorie: 'Maintenance',
      ),
      FAQ(
        id: '12',
        question: 'Quelle stratégie digitale recommandez-vous pour une startup ?',
        reponse: 'Site vitrine professionnel + présence réseaux sociaux + CRM simple + stratégie contenu + analytics pour mesurer la croissance dès le départ.',
        categorie: 'Stratégie Digitale',
      ),
    ];
  }

  // Charger le profil utilisateur
  Future<void> chargerProfil() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulation du chargement
      await Future.delayed(const Duration(seconds: 1));
      
      // En production, ici on appellerait l'API réelle de MPE Digital Solution
      _initializeFakeData();
      
      _errorMessage = '';
    } catch (error) {
      _errorMessage = 'Erreur lors du chargement du profil: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mettre à jour le profil
  Future<void> mettreAJourProfil(User updatedUser) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulation de la mise à jour
      await Future.delayed(const Duration(seconds: 1));
      
      _currentUser = updatedUser;
      _errorMessage = '';
      
      // En production, envoyer les données à l'API MPE Digital Solution
    } catch (error) {
      _errorMessage = 'Erreur lors de la mise à jour: $error';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Envoyer le formulaire de contact
  Future<void> envoyerFormulaireContact(ContactForm form) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulation de l'envoi
      await Future.delayed(const Duration(seconds: 2));
      
      // En production, envoyer à l'API MPE Digital Solution
      print('Demande de devis MPE Digital Solution: ${form.toJson()}');
      
      _errorMessage = '';
    } catch (error) {
      _errorMessage = 'Erreur lors de l\'envoi du formulaire: $error';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filtrer les FAQ par catégorie
  List<FAQ> filtrerFAQParCategorie(String categorie) {
    if (categorie.isEmpty) return _faqs;
    return _faqs.where((faq) => faq.categorie.toLowerCase() == categorie.toLowerCase()).toList();
  }

  // Rechercher dans les FAQ
  List<FAQ> rechercherFAQ(String query) {
    if (query.isEmpty) return _faqs;
    return _faqs.where((faq) => 
      faq.question.toLowerCase().contains(query.toLowerCase()) ||
      faq.reponse.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }

  // Obtenir les catégories uniques de FAQ
  List<String> get categoriesFAQ {
    final categories = _faqs.map((faq) => faq.categorie).toSet().toList();
    categories.insert(0, 'Toutes les catégories');
    return categories;
  }

  // Obtenir les statistiques du profil entreprise
  Map<String, dynamic> get statistiquesProfil {
    return {
      'projetsRealises': 12,
      'clientsSatisfaits': 15,
      'tauxFidelite': '92%',
      'anneesExperience': '3 ans',
      'supportMoyen': '2.4h',
      'prochainProjet': 'App Mobile Santé',
    };
  }

  // Obtenir les services populaires
  List<Service> get servicesPopulaires {
    return _services.sublist(0, 4); // Les 4 premiers services
  }

  // Simuler une demande de devis
  Future<void> simulerDemandeDevis(String serviceId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));
      // Simulation d'une demande de devis
      print('Devis demandé pour le service: $serviceId');
    } catch (error) {
      _errorMessage = 'Erreur lors de la demande: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Effacer les erreurs
  void effacerErreur() {
    _errorMessage = '';
    notifyListeners();
  }
  

  // Méthode pour récupérer les détails d'un service
  ServiceDetail getServiceDetail(String serviceId) {
    final serviceDetails = _getAllServiceDetails();
    return serviceDetails.firstWhere(
      (detail) => detail.id == serviceId,
      orElse: () => serviceDetails.first,
    );
  }

  List<ServiceDetail> _getAllServiceDetails() {
    return [
      ServiceDetail(
        id: '1',
        titre: 'Développement Web',
        description: 'Nous créons des sites web modernes, responsives et performants qui convertissent vos visiteurs en clients. De la conception à la mise en ligne, nous gérons tout le processus.',
        icone: '🌐',
        imageUrl: 'assets/images/web_dev.jpg',
        caracteristiques: [
          'Design responsive et moderne',
          'Optimisation SEO intégrée',
          'Intégration e-commerce',
          'Backend sécurisé',
          'Hébergement inclus',
          'Maintenance 6 mois offerte',
        ],
        etapes: [
          ServiceEtape(
            numero: 1,
            titre: 'Audit & Conception',
            description: 'Analyse de vos besoins et conception de l\'architecture technique',
            duree: '3-5 jours',
          ),
          ServiceEtape(
            numero: 2,
            titre: 'Design UI/UX',
            description: 'Création des maquettes et validation de l\'expérience utilisateur',
            duree: '5-7 jours',
          ),
          ServiceEtape(
            numero: 3,
            titre: 'Développement',
            description: 'Codage frontend et backend avec tests qualité',
            duree: '15-20 jours',
          ),
          ServiceEtape(
            numero: 4,
            titre: 'Livraison & Formation',
            description: 'Mise en production et formation à l\'utilisation',
            duree: '2-3 jours',
          ),
        ],
        tarifs: [
          ServiceTarif(
            package: 'Starter',
            prix: 1500000,
            periode: 'forfaitaire',
            inclusions: [
              'Site vitrine 5 pages',
              'Design responsive',
              'Formulaire de contact',
              'Hébergement 1 an',
              'Maintenance 3 mois',
            ],
          ),
          ServiceTarif(
            package: 'Business',
            prix: 2500000,
            periode: 'forfaitaire',
            inclusions: [
              'Site jusqu\'à 15 pages',
              'E-commerce basique',
              'Backend administrable',
              'SEO de base',
              'Maintenance 6 mois',
            ],
            populaire: true,
          ),
          ServiceTarif(
            package: 'Enterprise',
            prix: 4500000,
            periode: 'forfaitaire',
            inclusions: [
              'Site sur mesure illimité',
              'E-commerce avancé',
              'CRM intégré',
              'SEO avancé',
              'Maintenance 12 mois',
            ],
          ),
        ],
        technologies: ['React', 'Node.js', 'MongoDB', 'WordPress', 'Shopify'],
        dureeMoyenne: '4-6 semaines',
        delaiLivraison: '30 jours ouvrables',
        avantages: [
          ServiceAvantage(
            titre: 'Support 24/7',
            description: 'Assistance technique disponible à tout moment',
            icone: '🛟',
          ),
          ServiceAvantage(
            titre: 'Formation incluse',
            description: 'Formation complète à la gestion de votre site',
            icone: '🎓',
          ),
          ServiceAvantage(
            titre: 'SEO Optimisé',
            description: 'Votre site est conçu pour ranker sur Google',
            icone: '📈',
          ),
        ],
        faqSpecifique: [
          FAQ(
            id: 'web1',
            question: 'Quel est le délai de livraison moyen ?',
            reponse: 'En moyenne 4 à 6 semaines selon la complexité du projet.',
            categorie: 'Délais',
          ),
          FAQ(
            id: 'web2',
            question: 'Proposez-vous l\'hébergement ?',
            reponse: 'Oui, l\'hébergement est inclus dans tous nos packages la première année.',
            categorie: 'Hébergement',
          ),
        ],
      ),
      ServiceDetail(
        id: '2',
        titre: 'Applications Mobile',
        description: 'Développons ensemble l\'application mobile qui propulsera votre business. Applications natives et cross-platform pour toucher plus d\'utilisateurs.',
        icone: '📱',
        imageUrl: 'assets/images/mobile_dev.jpg',
        caracteristiques: [
          'iOS et Android compatibles',
          'Performance native',
          'Design Material/Cupertino',
          'Notifications push',
          'Hors-ligne possible',
          'Publication stores incluse',
        ],
        etapes: [
          ServiceEtape(
            numero: 1,
            titre: 'Spécifications',
            description: 'Définition des fonctionnalités et parcours utilisateur',
            duree: '5-7 jours',
          ),
          ServiceEtape(
            numero: 2,
            titre: 'Prototypage',
            description: 'Création des wireframes et validation UX',
            duree: '7-10 jours',
          ),
          ServiceEtape(
            numero: 3,
            titre: 'Développement',
            description: 'Codage, tests et optimisation performance',
            duree: '25-35 jours',
          ),
          ServiceEtape(
            numero: 4,
            titre: 'Publication',
            description: 'Soumission sur App Store et Google Play',
            duree: '7-14 jours',
          ),
        ],
        tarifs: [
          ServiceTarif(
            package: 'Basic',
            prix: 3000000,
            periode: 'forfaitaire',
            inclusions: [
              'App cross-platform',
              'Design standard',
              '5 écrans maximum',
              'Publication 1 store',
              'Maintenance 3 mois',
            ],
          ),
          ServiceTarif(
            package: 'Pro',
            prix: 5000000,
            periode: 'forfaitaire',
            inclusions: [
              'App native ou cross-platform',
              'Design personnalisé',
              'Écrans illimités',
              'Publication 2 stores',
              'API backend basique',
              'Maintenance 6 mois',
            ],
            populaire: true,
          ),
          ServiceTarif(
            package: 'Enterprise',
            prix: 8000000,
            periode: 'forfaitaire',
            inclusions: [
              'App native performante',
              'Design premium',
              'Fonctionnalités avancées',
              'Backend complet',
              'Analytics intégrés',
              'Maintenance 12 mois',
            ],
          ),
        ],
        technologies: ['Flutter', 'React Native', 'Swift', 'Kotlin', 'Firebase'],
        dureeMoyenne: '6-8 semaines',
        delaiLivraison: '45 jours ouvrables',
        avantages: [
          ServiceAvantage(
            titre: 'Code Propriétaire',
            description: 'Vous possédez 100% du code source',
            icone: '🔐',
          ),
          ServiceAvantage(
            titre: 'Multi-Platforme',
            description: 'Une seule base de code pour iOS et Android',
            icone: '📲',
          ),
          ServiceAvantage(
            titre: 'Performance',
            description: 'Applications optimisées pour fluidité et rapidité',
            icone: '⚡',
          ),
        ],
        faqSpecifique: [
          FAQ(
            id: 'mobile1',
            question: 'Native ou Cross-platform ?',
            reponse: 'Nous recommandons le cross-platform (Flutter) pour 95% des projets : performances quasi-natives et coût réduit.',
            categorie: 'Technique',
          ),
          FAQ(
            id: 'mobile2',
            question: 'Combien coûte la maintenance ?',
            reponse: 'À partir de 100,000 FCFA/mois selon la complexité et les mises à jour requises.',
            categorie: 'Coûts',
          ),
        ],
      ),
      // Ajouter les autres services similaires...
      // Ajoutez ces ServiceDetail dans la méthode _getAllServiceDetails()

ServiceDetail(
  id: '3',
  titre: 'Maintenance Informatique',
  description: 'Service de maintenance proactive et corrective pour garantir la continuité de vos activités. Intervention rapide et prévention des pannes.',
  icone: '🔧',
  imageUrl: 'assets/images/maintenance.jpg',
  caracteristiques: [
    'Intervention sur site sous 4h',
    'Maintenance préventive programmée',
    'Support téléphonique illimité',
    'Diagnostic gratuit',
    'Pièces détachées garanties',
    'Rapports mensuels détaillés',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Audit Initial',
      description: 'Diagnostic complet de votre parc informatique',
      duree: '2-3 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Plan de Maintenance',
      description: 'Élaboration du plan d\'intervention personnalisé',
      duree: '2 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Mise en Œuvre',
      description: 'Déploiement du plan de maintenance',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Suivi Continu',
      description: 'Monitoring et interventions régulières',
      duree: 'Continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Essentiel',
      prix: 75000,
      periode: 'par mois',
      inclusions: [
        'Support téléphonique',
        'Intervention sur site (2h/mois)',
        'Maintenance préventive basique',
        'Diagnostic à distance',
        'Rapport mensuel',
      ],
    ),
    ServiceTarif(
      package: 'Business',
      prix: 150000,
      periode: 'par mois',
      inclusions: [
        'Support illimité 8h-18h',
        'Intervention sur site (8h/mois)',
        'Maintenance préventive avancée',
        'Remplacement pièces (jusqu\'à 50k)',
        'Rapport détaillé hebdomadaire',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Enterprise',
      prix: 300000,
      periode: 'par mois',
      inclusions: [
        'Support 24/7',
        'Intervention illimitée',
        'Maintenance préventive complète',
        'Remplacement pièces (jusqu\'à 200k)',
        'Monitoring temps réel',
      ],
    ),
  ],
  technologies: ['TeamViewer', 'PRTG', 'Ninite', 'Acronis', 'Veeam'],
  dureeMoyenne: 'Contrat mensuel',
  delaiLivraison: 'Intervention sous 4h',
  avantages: [
    ServiceAvantage(
      titre: 'Réactivité',
      description: 'Intervention rapide pour minimiser les temps d\'arrêt',
      icone: '⚡',
    ),
    ServiceAvantage(
      titre: 'Prévention',
      description: 'Anticipation des pannes grâce à la maintenance préventive',
      icone: '🛡️',
    ),
    ServiceAvantage(
      titre: 'Expertise',
      description: 'Techniciens certifiés multi-marques',
      icone: '🎓',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'maint1',
      question: 'Quel est le délai d\'intervention moyen ?',
      reponse: 'Sous 4 heures en zone urbaine, 24 heures maximum en zone rurale.',
      categorie: 'Intervention',
    ),
    FAQ(
      id: 'maint2',
      question: 'Les pièces détachées sont-elles incluses ?',
      reponse: 'Oui, selon le forfait choisi (voir limites dans les inclusions).',
      categorie: 'Coûts',
    ),
  ],
),

ServiceDetail(
  id: '4',
  titre: 'Cybersécurité',
  description: 'Protégez votre entreprise contre les cybermenaces avec notre suite complète de sécurité. Audit, protection et formation pour une sécurité optimale.',
  icone: '🛡️',
  imageUrl: 'assets/images/cybersecurite.jpg',
  caracteristiques: [
    'Audit de sécurité complet',
    'Protection anti-ransomware',
    'Formation des employés',
    'Monitoring 24/7',
    'Sauvegarde cloud sécurisée',
    'Certification de conformité',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Audit de Vulnérabilités',
      description: 'Analyse complète de votre système d\'information',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Plan de Sécurité',
      description: 'Élaboration de la stratégie de protection',
      duree: '3-5 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Déploiement',
      description: 'Installation et configuration des solutions',
      duree: '7-10 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Formation & Suivi',
      description: 'Formation des équipes et monitoring continu',
      duree: '5 jours + continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Protection Basique',
      prix: 200000,
      periode: 'par mois',
      inclusions: [
        'Audit de sécurité initial',
        'Antivirus entreprise',
        'Firewall de base',
        'Formation sensibilisation',
        'Rapport mensuel sécurité',
      ],
    ),
    ServiceTarif(
      package: 'Sécurité Avancée',
      prix: 450000,
      periode: 'par mois',
      inclusions: [
        'Audit complet récurrent',
        'Protection EDR/XDR',
        'Firewall nouvelle génération',
        'Formation phishing',
        'Monitoring 24/7',
        'Sauvegarde cloud 500Go',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Sécurité Entreprise',
      prix: 800000,
      periode: 'par mois',
      inclusions: [
        'Audit continu',
        'Protection Zero-Trust',
        'SOC dédié',
        'Formations avancées',
        'Sauvegarde illimitée',
        'Certification ISO 27001',
      ],
    ),
  ],
  technologies: ['Fortinet', 'CrowdStrike', 'SIEM', 'MFA', 'VPN'],
  dureeMoyenne: '3-4 semaines',
  delaiLivraison: 'Déploiement en 15 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Protection Totale',
      description: 'Couverture complète contre toutes les cybermenaces',
      icone: '🔒',
    ),
    ServiceAvantage(
      titre: 'Conformité',
      description: 'Respect des normes RGPD et standards internationaux',
      icone: '📋',
    ),
    ServiceAvantage(
      titre: 'Expertise Certifiée',
      description: 'Équipe certifiée CISSP, CEH, Security+',
      icone: '🏅',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'cyber1',
      question: 'Quelle est la couverture géographique ?',
      reponse: 'Nous protégeons vos systèmes quel que soit l\'emplacement de vos équipes.',
      categorie: 'Couverture',
    ),
    FAQ(
      id: 'cyber2',
      question: 'Proposez-vous des tests d\'intrusion ?',
      reponse: 'Oui, nos tests d\'intrusion sont inclus dans les forfaits avancés.',
      categorie: 'Tests',
    ),
  ],
),

ServiceDetail(
  id: '5',
  titre: 'Réseaux & Infogérance',
  description: 'Gestion complète de votre infrastructure réseau et systèmes. Supervision 24/7, optimisation des performances et sécurité des données.',
  icone: '📡',
  imageUrl: 'assets/images/reseaux.jpg',
  caracteristiques: [
    'Supervision 24/7/365',
    'Sauvegarde automatique',
    'Gestion des accès',
    'Optimisation performance',
    'Rapports détaillés',
    'Alertes proactives',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Audit Infrastructure',
      description: 'Analyse complète du réseau existant',
      duree: '3-5 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Conception Architecture',
      description: 'Design de l\'infrastructure optimisée',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Migration & Déploiement',
      description: 'Transition vers la nouvelle infrastructure',
      duree: '10-15 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Infogérance Continue',
      description: 'Monitoring et gestion au quotidien',
      duree: 'Continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Starter',
      prix: 120000,
      periode: 'par mois',
      inclusions: [
        'Monitoring basique',
        'Sauvegarde 100Go',
        'Support 8h-18h',
        'Rapport hebdomadaire',
        'Mises à jour sécurité',
      ],
    ),
    ServiceTarif(
      package: 'Professional',
      prix: 250000,
      periode: 'par mois',
      inclusions: [
        'Monitoring avancé',
        'Sauvegarde 500Go',
        'Support 24/7',
        'Rapport quotidien',
        'Gestion des sauvegardes',
        'Optimisation performance',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Enterprise',
      prix: 500000,
      periode: 'par mois',
      inclusions: [
        'Monitoring complet',
        'Sauvegarde illimitée',
        'Support dédié',
        'Rapport temps réel',
        'Gestion proactive',
        'SLA 99.9%',
      ],
    ),
  ],
  technologies: ['Cisco', 'VMware', 'Azure', 'AWS', 'Docker', 'Kubernetes'],
  dureeMoyenne: '3-4 semaines',
  delaiLivraison: 'Déploiement en 20 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Disponibilité',
      description: 'SLA garanti jusqu\'à 99.9% de disponibilité',
      icone: '📊',
    ),
    ServiceAvantage(
      titre: 'Performance',
      description: 'Optimisation continue pour des performances maximales',
      icone: '🚀',
    ),
    ServiceAvantage(
      titre: 'Sécurité',
      description: 'Protection avancée des données et accès',
      icone: '🔐',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'reseau1',
      question: 'Quel est votre SLA (Service Level Agreement) ?',
      reponse: 'Jusqu\'à 99.9% selon le forfait, avec pénalités en cas de non-respect.',
      categorie: 'Garantie',
    ),
    FAQ(
      id: 'reseau2',
      question: 'Gérez-vous les sauvegardes cloud ?',
      reponse: 'Oui, nous gérons les sauvegardes locales et cloud avec chiffrement.',
      categorie: 'Sauvegarde',
    ),
  ],
),

ServiceDetail(
  id: '6',
  titre: 'Création d\'Entreprise',
  description: 'Accompagnement complet pour le lancement de votre entreprise. De l\'idée à la réalité, nous vous guidons à chaque étape.',
  icone: '🚀',
  imageUrl: 'assets/images/creation_entreprise.jpg',
  caracteristiques: [
    'Étude de marché complète',
    'Business plan détaillé',
    'Accompagnement juridique',
    'Stratégie digitale intégrée',
    'Recherche de financement',
    'Lancement opérationnel',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Validation Idée',
      description: 'Analyse de faisabilité et potentiel marché',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Business Plan',
      description: 'Rédaction du plan d\'affaires complet',
      duree: '10-15 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Formalités Juridiques',
      description: 'Immatriculation et constitution société',
      duree: '7-10 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Lancement Opérationnel',
      description: 'Mise en place et démarrage activités',
      duree: '15-20 jours',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Essentiel',
      prix: 750000,
      periode: 'forfaitaire',
      inclusions: [
        'Étude de marché basique',
        'Business plan standard',
        'Immatriculation SARL',
        'Comptabilité 3 mois',
        'Site vitrine basique',
      ],
    ),
    ServiceTarif(
      package: 'Business',
      prix: 1500000,
      periode: 'forfaitaire',
      inclusions: [
        'Étude de marché approfondie',
        'Business plan détaillé',
        'Choix forme juridique optimale',
        'Comptabilité 6 mois',
        'Site web professionnel',
        'Stratégie marketing 3 mois',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Premium',
      prix: 3000000,
      periode: 'forfaitaire',
      inclusions: [
        'Étude de marché complète',
        'Business plan investisseurs',
        'Accompagnement juridique premium',
        'Comptabilité 12 mois',
        'Site e-commerce',
        'Stratégie marketing 6 mois',
        'Recherche financement',
      ],
    ),
  ],
  technologies: ['Business Model Canvas', 'Lean Canvas', 'SWOT', 'PESTEL'],
  dureeMoyenne: '6-8 semaines',
  delaiLivraison: '45 jours ouvrables',
  avantages: [
    ServiceAvantage(
      titre: 'Expertise Multidisciplinaire',
      description: 'Équipe combinant experts juridiques, comptables et digitaux',
      icone: '👥',
    ),
    ServiceAvantage(
      titre: 'Gain de Temps',
      description: 'Réduction des délais de création jusqu\'à 70%',
      icone: '⏱️',
    ),
    ServiceAvantage(
      titre: 'Suivi Post-Création',
      description: 'Accompagnement 6 mois après le lancement',
      icone: '📈',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'creation1',
      question: 'Quel est le délai moyen pour créer une entreprise ?',
      reponse: 'Environ 45 jours du début à l\'opérationnel, contre 3-6 mois en autonomie.',
      categorie: 'Délais',
    ),
    FAQ(
      id: 'creation2',
      question: 'Proposez-vous des financements ?',
      reponse: 'Nous accompagnons dans la recherche de financements et préparons les dossiers.',
      categorie: 'Financement',
    ),
  ],
),

ServiceDetail(
  id: '7',
  titre: 'SEO & SEA',
  description: 'Augmentez votre visibilité en ligne avec nos stratégies SEO et SEA sur mesure. Atteignez la première page de Google et convertissez plus de visiteurs.',
  icone: '📈',
  imageUrl: 'assets/images/seo_sea.jpg',
  caracteristiques: [
    'Audit SEO complet',
    'Recherche mots-clés',
    'Optimisation on-page/off-page',
    'Campagnes Google Ads',
    'Reporting transparent',
    'A/B testing continu',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Audit & Stratégie',
      description: 'Analyse du site et définition de la stratégie',
      duree: '7-10 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Optimisation Technique',
      description: 'Corrections techniques et améliorations',
      duree: '10-15 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Lancement Campagnes',
      description: 'Mise en place SEO et lancement SEA',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Optimisation Continue',
      description: 'Monitoring et améliorations permanentes',
      duree: 'Continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'SEO Basique',
      prix: 100000,
      periode: 'par mois',
      inclusions: [
        'Audit SEO initial',
        'Optimisation basique',
        '10 mots-clés cibles',
        'Reporting mensuel',
        'Conseils d\'optimisation',
      ],
    ),
    ServiceTarif(
      package: 'SEO Avancé + SEA',
      prix: 250000,
      periode: 'par mois',
      inclusions: [
        'Audit SEO complet',
        'Optimisation avancée',
        '30 mots-clés cibles',
        'Campagne Google Ads (50k/mois)',
        'Reporting hebdomadaire',
        'A/B testing',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Performance Max',
      prix: 500000,
      periode: 'par mois',
      inclusions: [
        'SEO technique avancé',
        'Netlinking qualité',
        'Mots-clés illimités',
        'Campagnes multi-canaux',
        'Reporting temps réel',
        'Optimisation algorithmique',
      ],
    ),
  ],
  technologies: ['Google Analytics', 'SEMrush', 'Ahrefs', 'Google Ads', 'Search Console'],
  dureeMoyenne: '3-6 mois pour résultats SEO',
  delaiLivraison: 'Premiers résultats SEA en 48h',
  avantages: [
    ServiceAvantage(
      titre: 'Transparence Totale',
      description: 'Accès direct à tous les comptes et données',
      icone: '🔍',
    ),
    ServiceAvantage(
      titre: 'ROI Mesurable',
      description: 'Suivi précis du retour sur investissement',
      icone: '💰',
    ),
    ServiceAvantage(
      titre: 'Expertise Certifiée',
      description: 'Équipe certifiée Google Partners',
      icone: '🏆',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'seo1',
      question: 'En combien de temps vois-on les résultats SEO ?',
      reponse: 'Premières améliorations en 1-2 mois, résultats significatifs en 3-6 mois.',
      categorie: 'Délais',
    ),
    FAQ(
      id: 'seo2',
      question: 'Le budget publicitaire est-il inclus ?',
      reponse: 'Non, le budget publicitaire est séparé et géré de façon transparente.',
      categorie: 'Budget',
    ),
  ],
),

ServiceDetail(
  id: '8',
  titre: 'Gestion Numérique',
  description: 'Transformez votre gestion d\'entreprise avec nos solutions digitales. CRM, ERP et automatisation pour une efficacité maximale.',
  icone: '💼',
  imageUrl: 'assets/images/gestion_numerique.jpg',
  caracteristiques: [
    'CRM personnalisé',
    'ERP adapté PME',
    'Automatisation processus',
    'Analytics en temps réel',
    'Formation complète',
    'Support dédié',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Analyse des Processus',
      description: 'Cartographie des processus métier',
      duree: '7-10 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Configuration Solution',
      description: 'Paramétrage et personnalisation',
      duree: '15-20 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Formation Équipes',
      description: 'Formation intensive des utilisateurs',
      duree: '5-10 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Déploiement & Support',
      description: 'Mise en production et accompagnement',
      duree: '5-7 jours + continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'CRM Starter',
      prix: 150000,
      periode: 'par mois',
      inclusions: [
        'CRM jusqu\'à 5 utilisateurs',
        'Formation de base',
        'Support standard',
        'Intégration email',
        'Reporting basique',
      ],
    ),
    ServiceTarif(
      package: 'ERP Business',
      prix: 350000,
      periode: 'par mois',
      inclusions: [
        'ERP complet (10 utilisateurs)',
        'Formation avancée',
        'Support prioritaire',
        'Automatisation processus',
        'Analytics avancés',
        'Mobile app incluse',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Solution Entreprise',
      prix: 600000,
      periode: 'par mois',
      inclusions: [
        'ERP + CRM illimité',
        'Formation certifiante',
        'Support 24/7',
        'Développements sur mesure',
        'BI et prédictions',
        'Intégrations API',
      ],
    ),
  ],
  technologies: ['Salesforce', 'Odoo', 'Zoho', 'HubSpot', 'Power BI', 'Tableau'],
  dureeMoyenne: '6-8 semaines',
  delaiLivraison: 'Déploiement en 30 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Productivité ×3',
      description: 'Multiplication de l\'efficacité des équipes',
      icone: '📊',
    ),
    ServiceAvantage(
      titre: 'Décisions Éclairées',
      description: 'Données en temps réel pour meilleures décisions',
      icone: '🎯',
    ),
    ServiceAvantage(
      titre: 'Évolutivité',
      description: 'Solutions qui grandissent avec votre entreprise',
      icone: '🌱',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'gestion1',
      question: 'Peut-on importer nos données existantes ?',
      reponse: 'Oui, nous gérons la migration complète de vos données.',
      categorie: 'Migration',
    ),
    FAQ(
      id: 'gestion2',
      question: 'Proposez-vous des solutions cloud ou on-premise ?',
      reponse: 'Les deux, mais nous recommandons le cloud pour sa flexibilité et sécurité.',
      categorie: 'Déploiement',
    ),
  ],
),

ServiceDetail(
  id: '9',
  titre: 'Évaluation Éligibilité',
  description: 'Analyse approfondie de votre profil pour déterminer vos options d\'immigration. Recommandations personnalisées et stratégie optimale.',
  icone: '📊',
  imageUrl: 'assets/images/evaluation_eligibilite.jpg',
  caracteristiques: [
    'Analyse multi-critères',
    'Score de faisabilité',
    'Recommandations programmes',
    'Stratégie personnalisée',
    'Rapport détaillé',
    'Consultation expert incluse',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Questionnaire Détaillé',
      description: 'Collecte complète de vos informations',
      duree: '1-2 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Analyse Expert',
      description: 'Évaluation par nos consultants certifiés',
      duree: '3-5 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Rapport Personnalisé',
      description: 'Préparation du rapport d\'éligibilité',
      duree: '2-3 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Consultation Explicative',
      description: 'Revue détaillée des résultats et options',
      duree: '1-2 heures',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Évaluation Express',
      prix: 25000,
      periode: 'forfaitaire',
      inclusions: [
        'Analyse basique',
        'Score éligibilité',
        'Rapport sommaire',
        '3 programmes recommandés',
      ],
    ),
    ServiceTarif(
      package: 'Évaluation Complète',
      prix: 50000,
      periode: 'forfaitaire',
      inclusions: [
        'Analyse approfondie',
        'Score détaillé',
        'Rapport complet',
        'Tous programmes éligibles',
        'Consultation téléphonique 30min',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Évaluation Premium',
      prix: 100000,
      periode: 'forfaitaire',
      inclusions: [
        'Analyse experte',
        'Stratégie personnalisée',
        'Rapport premium',
        'Plan d\'action détaillé',
        'Consultation en présentiel 1h',
      ],
    ),
  ],
  technologies: ['Systèmes de points', 'Bases de données programmes', 'Outils d\'analyse'],
  dureeMoyenne: '5-7 jours',
  delaiLivraison: 'Rapport sous 7 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Gratuit si Inéligible',
      description: 'Remboursement si aucun programme trouvé',
      icone: '💰',
    ),
    ServiceAvantage(
      titre: 'Expertise Réelle',
      description: 'Consultants anciens agents d\'immigration',
      icone: '🎓',
    ),
    ServiceAvantage(
      titre: 'Transparence Totale',
      description: 'Tous les critères et scores expliqués',
      icone: '🔍',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'eval1',
      question: 'L\'évaluation garantit-elle l\'acceptation ?',
      reponse: 'Non, mais elle maximise vos chances en identifiant les programmes adaptés.',
      categorie: 'Garantie',
    ),
    FAQ(
      id: 'eval2',
      question: 'Quels critères sont analysés ?',
      reponse: 'Âge, éducation, expérience, langue, finances, etc. selon le programme.',
      categorie: 'Critères',
    ),
  ],
),

ServiceDetail(
  id: '10',
  titre: 'Dossier d\'Immigration',
  description: 'Préparation complète et minutieuse de votre dossier d\'immigration. Expertise certifiée pour maximiser vos chances de succès.',
  icone: '📁',
  imageUrl: 'assets/images/dossier_immigration.jpg',
  caracteristiques: [
    'Checklist personnalisée',
    'Vérification exhaustive',
    'Traduction certifiée',
    'Rédaction professionnelle',
    'Relecture multiple',
    'Soumission assistée',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Planification Documents',
      description: 'Établissement de la liste personnalisée',
      duree: '3-5 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Collecte & Traduction',
      description: 'Assistance pour obtention et traduction',
      duree: '15-20 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Rédaction & Préparation',
      description: 'Préparation des formulaires et lettres',
      duree: '10-15 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Validation Finale',
      description: 'Relecture et soumission',
      duree: '5-7 jours',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Préparation Basique',
      prix: 300000,
      periode: 'forfaitaire',
      inclusions: [
        'Vérification documents',
        'Rédaction lettres standard',
        'Checklist personnalisée',
        'Guide de soumission',
      ],
    ),
    ServiceTarif(
      package: 'Préparation Complète',
      prix: 600000,
      periode: 'forfaitaire',
      inclusions: [
        'Gestion complète dossier',
        'Rédaction lettres personnalisées',
        'Traduction 10 documents',
        'Relecture par expert',
        'Soumission assistée',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Accompagnement Premium',
      prix: 1000000,
      periode: 'forfaitaire',
      inclusions: [
        'Gestion totale du dossier',
        'Rédaction par avocat',
        'Traduction illimitée',
        'Relectures multiples',
        'SLA délai traitement',
        'Support jusqu\'à décision',
      ],
    ),
  ],
  technologies: ['Portails officiels', 'Outils de traduction', 'Systèmes de suivi'],
  dureeMoyenne: '4-6 semaines',
  delaiLivraison: 'Dossier prêt en 30 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Taux de Réussite 95%',
      description: 'Dossiers complets et conformes aux standards',
      icone: '📈',
    ),
    ServiceAvantage(
      titre: 'Experts Certifiés',
      description: 'Consultants RCIC et avocats spécialisés',
      icone: '⚖️',
    ),
    ServiceAvantage(
      titre: 'Stress Réduit',
      description: 'Nous gérons toute la complexité administrative',
      icone: '😊',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'dossier1',
      question: 'Que se passe-t-il en cas de rejet ?',
      reponse: 'Analyse des causes et réouverture du dossier sans frais supplémentaires.',
      categorie: 'Garantie',
    ),
    FAQ(
      id: 'dossier2',
      question: 'Puis-je suivre l\'avancement ?',
      reponse: 'Oui, accès à notre plateforme de suivi en temps réel.',
      categorie: 'Suivi',
    ),
  ],
),

ServiceDetail(
  id: '11',
  titre: 'Consultation Juridique',
  description: 'Conseils juridiques spécialisés en immigration par nos avocats partenaires. Expertise pointue pour les cas complexes.',
  icone: '⚖️',
  imageUrl: 'assets/images/consultation_juridique.jpg',
  caracteristiques: [
    'Avocats spécialisés',
    'Analyse cas complexe',
    'Stratégie juridique',
    'Représentation possible',
    'Confidentialité absolue',
    'Honoraires transparents',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Pré-analyse',
      description: 'Revue préliminaire de votre situation',
      duree: '2-3 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Consultation',
      description: 'Entretien détaillé avec l\'avocat',
      duree: '1-2 heures',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Avis Juridique',
      description: 'Rédaction de l\'avis juridique écrit',
      duree: '5-7 jours',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Plan d\'Action',
      description: 'Recommandations stratégiques',
      duree: '3-5 jours',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Consultation Standard',
      prix: 50000,
      periode: 'par heure',
      inclusions: [
        'Consultation 1h',
        'Avis oral',
        'Recommandations basiques',
        'Devis pour suite',
      ],
    ),
    ServiceTarif(
      package: 'Consultation Complète',
      prix: 150000,
      periode: 'forfaitaire',
      inclusions: [
        'Consultation 2h',
        'Avis juridique écrit',
        'Analyse documents',
        'Plan d\'action détaillé',
        'Follow-up 15 jours',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Accompagnement Juridique',
      prix: 500000,
      periode: 'forfaitaire',
      inclusions: [
        'Consultations illimitées 1 mois',
        'Avis juridique complet',
        'Représentation administrative',
        'Négociation avec autorités',
        'Support jusqu\'à résolution',
      ],
    ),
  ],
  technologies: ['Bases juridiques', 'Jurisprudence', 'Réglementations'],
  dureeMoyenne: '1-2 semaines',
  delaiLivraison: 'Consultation sous 7 jours',
  avantages: [
    ServiceAvantage(
      titre: 'Expertise Réelle',
      description: 'Avocats avec 10+ ans d\'expérience en immigration',
      icone: '🎓',
    ),
    ServiceAvantage(
      titre: 'Cas Complexes',
      description: 'Spécialisation dans les situations difficiles',
      icone: '🎯',
    ),
    ServiceAvantage(
      titre: 'Représentation',
      description: 'Possibilité de représentation légale',
      icone: '⚖️',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'juridique1',
      question: 'Les consultations sont-elles confidentielles ?',
      reponse: 'Absolument, protégé par le secret professionnel avocat-client.',
      categorie: 'Confidentialité',
    ),
    FAQ(
      id: 'juridique2',
      question: 'Pouvez-vous représenter en appel ?',
      reponse: 'Oui, nos avocats peuvent vous représenter devant les tribunaux.',
      categorie: 'Représentation',
    ),
  ],
),

ServiceDetail(
  id: '13',
  titre: 'Suivi de Dossier',
  description: 'Monitoring en temps réel de l\'avancement de votre demande. Alertes proactives et mises à jour régulières.',
  icone: '🔄',
  imageUrl: 'assets/images/suivi_dossier.jpg',
  caracteristiques: [
    'Tableau de bord temps réel',
    'Alertes automatiques',
    'Mises à jour quotidiennes',
    'Historique complet',
    'Support réactif',
    'Rapports périodiques',
  ],
  etapes: [
    ServiceEtape(
      numero: 1,
      titre: 'Configuration Suivi',
      description: 'Paramétrage de votre espace personnel',
      duree: '1-2 jours',
    ),
    ServiceEtape(
      numero: 2,
      titre: 'Intégration Dossier',
      description: 'Liaison avec les systèmes officiels',
      duree: '3-5 jours',
    ),
    ServiceEtape(
      numero: 3,
      titre: 'Monitoring Actif',
      description: 'Surveillance continue des statuts',
      duree: 'Continu',
    ),
    ServiceEtape(
      numero: 4,
      titre: 'Alertes & Reporting',
      description: 'Notifications et rapports réguliers',
      duree: 'Continu',
    ),
  ],
  tarifs: [
    ServiceTarif(
      package: 'Suivi Basique',
      prix: 25000,
      periode: 'par mois',
      inclusions: [
        'Accès tableau de bord',
        'Mises à jour hebdomadaires',
        'Alertes statut important',
        'Support email',
      ],
    ),
    ServiceTarif(
      package: 'Suivi Professionnel',
      prix: 50000,
      periode: 'par mois',
      inclusions: [
        'Mises à jour quotidiennes',
        'Alertes en temps réel',
        'Rapports hebdomadaires',
        'Support téléphonique',
        'Analyse délais',
      ],
      populaire: true,
    ),
    ServiceTarif(
      package: 'Suivi Premium',
      prix: 100000,
      periode: 'par mois',
      inclusions: [
        'Monitoring 24/7',
        'Alertes SMS/Email/Push',
        'Rapports détaillés',
        'Support dédié',
        'Intervention proactive',
        'Prédictions délais',
      ],
    ),
  ],
  technologies: ['APIs officielles', 'Systèmes de monitoring', 'Alertes multi-canaux'],
  dureeMoyenne: 'Durée du processus',
  delaiLivraison: 'Activation en 48h',
  avantages: [
    ServiceAvantage(
      titre: 'Transparence Totale',
      description: 'Voir exactement où en est votre dossier',
      icone: '👁️',
    ),
    ServiceAvantage(
      titre: 'Réactivité',
      description: 'Intervention rapide en cas de problème',
      icone: '⚡',
    ),
    ServiceAvantage(
      titre: 'Sérénité',
      description: 'Plus besoin de vérifier constamment les statuts',
      icone: '😌',
    ),
  ],
  faqSpecifique: [
    FAQ(
      id: 'suivi1',
      question: 'Les données sont-elles à jour en temps réel ?',
      reponse: 'Oui, synchronisation automatique avec les systèmes officiels.',
      categorie: 'Actualisation',
    ),
    FAQ(
      id: 'suivi2',
      question: 'Puis-je donner accès à ma famille ?',
      reponse: 'Oui, partage d\'accès sécurisé possible.',
      categorie: 'Partage',
    ),
  ],
),
    ];
  }

  // Méthode pour demander un devis
  Future<void> demanderDevisService({
    required String serviceId,
    required String nom,
    required String email,
    required String telephone,
    required String descriptionProjet,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));
      print('Devis demandé pour service $serviceId: $nom, $email');
      // En production, envoyer à l'API
    } catch (error) {
      _errorMessage = 'Erreur lors de la demande de devis: $error';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}