// features/dossiers/logic/dossier_provider.dart
import 'package:flutter/foundation.dart';
import '../models/dossier_models.dart';

class DossierProvider with ChangeNotifier {
  List<Dossier> _dossiers = [];
  bool _isLoading = false;
  String? _error;

  // Données fictives
  final List<Dossier> _dossiersFictifs = [
    Dossier(
      id: '1',
      titre: 'Dossier Visa Touristique',
      type: 'Visa',
      statut: 'en_cours',
      dateCreation: DateTime.now().subtract(Duration(days: 5)),
      dateDerniereMaj: DateTime.now().subtract(Duration(days: 1)),
      clientId: 'client1',
      traiteurId: 'traiteur1',
      conseillerId: 'conseiller1',
    ),
    Dossier(
      id: '2',
      titre: 'Dossier Études France',
      type: 'Étudiant',
      statut: 'valide',
      dateCreation: DateTime.now().subtract(Duration(days: 15)),
      dateDerniereMaj: DateTime.now().subtract(Duration(days: 2)),
      clientId: 'client1',
      traiteurId: 'traiteur2',
      conseillerId: 'conseiller1',
    ),
    Dossier(
      id: '3',
      titre: 'Dossier Immigration Canada',
      type: 'Immigration',
      statut: 'rejete',
      dateCreation: DateTime.now().subtract(Duration(days: 10)),
      dateDerniereMaj: DateTime.now().subtract(Duration(days: 3)),
      clientId: 'client1',
      traiteurId: 'traiteur1',
      conseillerId: 'conseiller2',
    ),
  ];

  final List<Etape> _etapesFictives = [
    Etape(
      id: '1',
      nom: 'Soumission',
      description: 'Dossier soumis et en attente de validation',
      statut: 'termine',
      dateDebut: DateTime.now().subtract(Duration(days: 5)),
      dateFin: DateTime.now().subtract(Duration(days: 4)),
    ),
    Etape(
      id: '2',
      nom: 'Vérification documents',
      description: 'Vérification de la complétude des documents',
      statut: 'termine',
      dateDebut: DateTime.now().subtract(Duration(days: 4)),
      dateFin: DateTime.now().subtract(Duration(days: 3)),
    ),
    Etape(
      id: '3',
      nom: 'Traitement administratif',
      description: 'Traitement par le service administratif',
      statut: 'en_cours',
      dateDebut: DateTime.now().subtract(Duration(days: 2)),
      dateFin: DateTime.now().add(Duration(days: 2)),
    ),
    Etape(
      id: '4',
      nom: 'Décision finale',
      description: 'Attente de la décision finale',
      statut: 'non_commence',
      dateDebut: DateTime.now().add(Duration(days: 3)),
      dateFin: DateTime.now().add(Duration(days: 5)),
    ),
  ];

  // Getters
  List<Dossier> get dossiers => _dossiers;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Charger les dossiers
  Future<void> chargerDossiers() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2)); // Simulation chargement

    try {
      _dossiers = _dossiersFictifs;
      _error = null;
    } catch (e) {
      _error = 'Erreur lors du chargement des dossiers';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Soumettre un nouveau dossier
  Future<bool> soumettreDossier(DossierRequest request) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 3)); // Simulation soumission

    try {
      final nouveauDossier = Dossier(
        id: '${_dossiers.length + 1}',
        titre: request.titre,
        type: request.type,
        statut: 'en_attente',
        dateCreation: DateTime.now(),
        dateDerniereMaj: DateTime.now(),
        clientId: 'client1', // ID fictif
        traiteurId: '',
        conseillerId: '',
      );

      _dossiers.insert(0, nouveauDossier);
      _error = null;
      return true;
    } catch (e) {
      _error = 'Erreur lors de la soumission du dossier';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Récupérer les étapes d'un dossier
  List<Etape> getEtapesPourDossier(String dossierId) {
    return _etapesFictives;
  }

  // Mettre à jour le statut d'un dossier
  Future<void> mettreAJourStatut(String dossierId, String nouveauStatut) async {
    final index = _dossiers.indexWhere((dossier) => dossier.id == dossierId);
    if (index != -1) {
      _dossiers[index] = _dossiers[index].copyWith(
        statut: nouveauStatut,
        dateDerniereMaj: DateTime.now(),
      );
      notifyListeners();
    }
  }

  // Rechercher des dossiers
  List<Dossier> rechercherDossiers(String query) {
    if (query.isEmpty) return _dossiers;
    
    return _dossiers.where((dossier) {
      return dossier.titre.toLowerCase().contains(query.toLowerCase()) ||
             dossier.type.toLowerCase().contains(query.toLowerCase()) ||
             dossier.statut.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}

// Extension pour copier un dossier avec des valeurs modifiées
extension DossierCopyWith on Dossier {
  Dossier copyWith({
    String? id,
    String? titre,
    String? type,
    String? statut,
    DateTime? dateCreation,
    DateTime? dateDerniereMaj,
    String? clientId,
    String? traiteurId,
    String? conseillerId,
  }) {
    return Dossier(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      type: type ?? this.type,
      statut: statut ?? this.statut,
      dateCreation: dateCreation ?? this.dateCreation,
      dateDerniereMaj: dateDerniereMaj ?? this.dateDerniereMaj,
      clientId: clientId ?? this.clientId,
      traiteurId: traiteurId ?? this.traiteurId,
      conseillerId: conseillerId ?? this.conseillerId,
    );
  }
}