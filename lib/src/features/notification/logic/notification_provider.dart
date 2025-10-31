// features/notifications/logic/notification_provider.dart
import 'package:flutter/foundation.dart';
import '../models/notification_models.dart';

class NotificationProvider with ChangeNotifier {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;
  String? _error;

  // Données fictives
  final List<NotificationModel> _notificationsFictives = [
    NotificationModel(
      id: '1',
      type: 'rappel',
      contenu: 'Votre dossier Visa France doit être complété avant le 30/12/2024',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      destinataireId: 'client1',
      statutLu: false,
    ),
    NotificationModel(
      id: '2',
      type: 'guide',
      contenu: 'Nouveau guide disponible : Comment préparer son dossier de visa',
      date: DateTime.now().subtract(const Duration(days: 1)),
      destinataireId: 'client1',
      statutLu: true,
    ),
    NotificationModel(
      id: '3',
      type: 'alerte',
      contenu: 'Votre rendez-vous avec le conseiller est confirmé pour demain',
      date: DateTime.now().subtract(const Duration(days: 2)),
      destinataireId: 'client1',
      statutLu: true,
    ),
    NotificationModel(
      id: '4',
      type: 'statut',
      contenu: 'Votre dossier a été traité par le service administratif',
      date: DateTime.now().subtract(const Duration(days: 3)),
      destinataireId: 'client1',
      statutLu: false,
    ),
    NotificationModel(
      id: '5',
      type: 'promotion',
      contenu: 'Profitez de -20% sur les services de traduction ce mois-ci',
      date: DateTime.now().subtract(const Duration(days: 4)),
      destinataireId: 'client1',
      statutLu: true,
    ),
  ];

  // Getters
  List<NotificationModel> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Statistiques
  int get nombreNotificationsNonLues => _notifications.where((n) => !n.statutLu).length;
  int get nombreNotificationsLues => _notifications.where((n) => n.statutLu).length;
  int get totalNotifications => _notifications.length;

  // Pourcentage de notifications lues
  double get pourcentageNotificationsLues {
    if (_notifications.isEmpty) return 0.0;
    return (nombreNotificationsLues / totalNotifications) * 100;
  }

  // Distribution par type
  Map<String, int> get distributionParType {
    final map = <String, int>{};
    for (final notification in _notifications) {
      map[notification.type] = (map[notification.type] ?? 0) + 1;
    }
    return map;
  }

  // Charger les notifications
  Future<void> chargerNotifications() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    try {
      _notifications = _notificationsFictives;
      _error = null;
    } catch (e) {
      _error = 'Erreur lors du chargement des notifications';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Marquer une notification comme lue
  Future<void> marquerCommeLue(String notificationId) async {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1 && !_notifications[index].statutLu) {
      _notifications[index] = _notifications[index].copyWith(statutLu: true);
      notifyListeners();
    }
  }

  // Marquer toutes comme lues
  Future<void> marquerToutesCommeLues() async {
    for (int i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].statutLu) {
        _notifications[i] = _notifications[i].copyWith(statutLu: true);
      }
    }
    notifyListeners();
  }

  // Supprimer une notification
  Future<void> supprimerNotification(String notificationId) async {
    _notifications.removeWhere((n) => n.id == notificationId);
    notifyListeners();
  }

  // Ajouter une notification (pour les tests)
  Future<void> ajouterNotification(NotificationModel notification) async {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  // Filtrer par type
  List<NotificationModel> filtrerParType(String type) {
    if (type == 'tous') return _notifications;
    return _notifications.where((n) => n.type == type).toList();
  }

  // Rechercher des notifications
  List<NotificationModel> rechercherNotifications(String query) {
    if (query.isEmpty) return _notifications;
    
    return _notifications.where((notification) {
      return notification.contenu.toLowerCase().contains(query.toLowerCase()) ||
             notification.type.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Simuler la réception d'une nouvelle notification
  void simulerNouvelleNotification() {
    final nouvellesNotifications = [
      NotificationModel(
        id: '${_notifications.length + 1}',
        type: 'rappel',
        contenu: 'N\'oubliez pas de soumettre les documents manquants pour votre dossier',
        date: DateTime.now(),
        destinataireId: 'client1',
        statutLu: false,
      ),
      NotificationModel(
        id: '${_notifications.length + 2}',
        type: 'guide',
        contenu: 'Guide mis à jour : Procédures de visa pour le Canada',
        date: DateTime.now(),
        destinataireId: 'client1',
        statutLu: false,
      ),
    ];

    _notifications.insertAll(0, nouvellesNotifications);
    notifyListeners();
  }
}