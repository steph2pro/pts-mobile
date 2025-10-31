// features/messagerie/logic/messagerie_provider.dart
import 'package:flutter/foundation.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:ptsmobile/src/features/messagerie/models/message_models.dart';

class MessagerieProvider with ChangeNotifier {
  List<Conversation> _conversations = [];
  List<User> _traiteursDisponibles = [];
  List<Message> _messages = [];
  bool _isLoading = false;
  String? _error;

  // Données fictives
  final List<User> _traiteursFictifs = [
    User(
      id: 'traiteur1',
      nom: 'Dupont',
      prenom: 'Marie',
      email: 'marie.dupont@traiteur.com',
      motDePasse: '',
      role: 'traiteur',
      statut: 'actif',
      dateCreation: DateTime.now().subtract(const Duration(days: 180)),
    ),
    User(
      id: 'traiteur2',
      nom: 'Martin',
      prenom: 'Pierre',
      email: 'pierre.martin@traiteur.com',
      motDePasse: '',
      role: 'traiteur',
      statut: 'actif',
      dateCreation: DateTime.now().subtract(const Duration(days: 150)),
    ),
    User(
      id: 'traiteur3',
      nom: 'Bernard',
      prenom: 'Sophie',
      email: 'sophie.bernard@traiteur.com',
      motDePasse: '',
      role: 'traiteur',
      statut: 'actif',
      dateCreation: DateTime.now().subtract(const Duration(days: 120)),
    ),
  ];

  final List<Conversation> _conversationsFictives = [
    Conversation(
      id: 'conv1',
      dossierId: '1',
      participants: ['client1', 'traiteur1'],
    ),
    Conversation(
      id: 'conv2',
      dossierId: '2',
      participants: ['client1', 'traiteur2'],
    ),
  ];

  final List<Message> _messagesFictifs = [
    Message(
      id: 'msg1',
      contenu: 'Bonjour, j\'ai bien reçu votre dossier Visa France.',
      dateEnvoi: DateTime.now().subtract(const Duration(hours: 2)),
      expediteurId: 'traiteur1',
      destinataireId: 'client1',
      statutLu: true,
    ),
    Message(
      id: 'msg2',
      contenu: 'Merci ! Quand pensez-vous pouvoir le traiter ?',
      dateEnvoi: DateTime.now().subtract(const Duration(hours: 1)),
      expediteurId: 'client1',
      destinataireId: 'traiteur1',
      statutLu: true,
    ),
    Message(
      id: 'msg3',
      contenu: 'Je vais le commencer demain matin.',
      dateEnvoi: DateTime.now().subtract(const Duration(minutes: 30)),
      expediteurId: 'traiteur1',
      destinataireId: 'client1',
      statutLu: false,
    ),
  ];

  // Getters
  List<Conversation> get conversations => _conversations;
  List<User> get traiteursDisponibles => _traiteursDisponibles;
  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Charger les conversations
  Future<void> chargerConversations() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    try {
      _conversations = _conversationsFictives;
      _traiteursDisponibles = _traiteursFictifs;
      _error = null;
    } catch (e) {
      _error = 'Erreur lors du chargement des conversations';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Charger les messages d'une conversation
  Future<void> chargerMessages(String conversationId) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    try {
      _messages = _messagesFictifs;
      _error = null;
    } catch (e) {
      _error = 'Erreur lors du chargement des messages';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Envoyer un message texte
  Future<bool> envoyerMessage({
    required String conversationId,
    required String contenu,
    required String expediteurId,
    required String destinataireId,
  }) async {
    final nouveauMessage = Message(
      id: 'msg_${_messages.length + 1}',
      contenu: contenu,
      dateEnvoi: DateTime.now(),
      expediteurId: expediteurId,
      destinataireId: destinataireId,
      statutLu: false,
    );

    _messages.add(nouveauMessage);
    notifyListeners();

    // Simulation d'une réponse automatique
    if (!contenu.toLowerCase().contains('merci')) {
      await Future.delayed(const Duration(seconds: 2));
      
      final reponse = Message(
        id: 'msg_${_messages.length + 1}',
        contenu: _genererReponseAutomatique(contenu),
        dateEnvoi: DateTime.now(),
        expediteurId: destinataireId,
        destinataireId: expediteurId,
        statutLu: false,
      );

      _messages.add(reponse);
      notifyListeners();
    }

    return true;
  }

  String _genererReponseAutomatique(String message) {
    if (message.toLowerCase().contains('bonjour') || message.toLowerCase().contains('salut')) {
      return 'Bonjour ! Comment puis-je vous aider ?';
    } else if (message.toLowerCase().contains('délai') || message.toLowerCase().contains('temps')) {
      return 'Le traitement prend généralement 5 à 7 jours ouvrés.';
    } else if (message.toLowerCase().contains('document') || message.toLowerCase().contains('pièce')) {
      return 'J\'ai bien reçu vos documents. Je les vérifie et vous tiens au courant.';
    } else {
      return 'Je prends note de votre message et reviens vers vous rapidement.';
    }
  }

  // Démarrer une nouvelle conversation
  Future<Conversation?> demarrerConversation({
    required String dossierId,
    required String traiteurId,
    required String clientId,
  }) async {
    final nouvelleConversation = Conversation(
      id: 'conv_${_conversations.length + 1}',
      dossierId: dossierId,
      participants: [clientId, traiteurId],
    );

    _conversations.insert(0, nouvelleConversation);
    notifyListeners();

    return nouvelleConversation;
  }

  // Marquer les messages comme lus
  void marquerCommeLus(String conversationId) {
    for (var message in _messages) {
      if (message.destinataireId == 'client1' && !message.statutLu) {
        final index = _messages.indexOf(message);
        _messages[index] = message.copyWith(statutLu: true);
      }
    }
    notifyListeners();
  }

  // Rechercher des conversations
  List<Conversation> rechercherConversations(String query) {
    if (query.isEmpty) return _conversations;
    
    return _conversations.where((conv) {
      final traiteur = _getTraiteurDeConversation(conv);
      return traiteur.nom.toLowerCase().contains(query.toLowerCase()) ||
             traiteur.prenom.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  User _getTraiteurDeConversation(Conversation conversation) {
    final traiteurId = conversation.participants.firstWhere(
      (id) => id.startsWith('traiteur'),
      orElse: () => '',
    );
    
    return _traiteursDisponibles.firstWhere(
      (traiteur) => traiteur.id == traiteurId,
      orElse: () => _traiteursDisponibles.first,
    );
  }
}

// Extension pour copier un message
extension MessageCopyWith on Message {
  Message copyWith({
    String? id,
    String? contenu,
    DateTime? dateEnvoi,
    String? expediteurId,
    String? destinataireId,
    bool? statutLu,
  }) {
    return Message(
      id: id ?? this.id,
      contenu: contenu ?? this.contenu,
      dateEnvoi: dateEnvoi ?? this.dateEnvoi,
      expediteurId: expediteurId ?? this.expediteurId,
      destinataireId: destinataireId ?? this.destinataireId,
      statutLu: statutLu ?? this.statutLu,
    );
  }
}