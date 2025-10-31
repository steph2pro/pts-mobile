// features/notifications/ui/notifications_list_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/notification_provider.dart';
import '../models/notification_models.dart';

@RoutePage()
class NotificationsListScreen extends StatefulWidget {
  const NotificationsListScreen({super.key});

  @override
  State<NotificationsListScreen> createState() => _NotificationsListScreenState();
}

class _NotificationsListScreenState extends State<NotificationsListScreen> {
  final _searchController = TextEditingController();
  String _filtreSelectionne = 'tous';

  final List<String> _filtres = ['tous', 'rappel', 'guide', 'alerte', 'statut', 'promotion'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationProvider>().chargerNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final notificationProvider = Provider.of<NotificationProvider>(context);
    final notifications = _getNotificationsFiltrees(notificationProvider);

    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   centerTitle: true, // 🟢 important !
      //   title: Text('Alertes',
      //      style: context.textTheme.titleLarge!.copyWith(
      //        fontSize: 20,
      //        color: context.colorScheme.primary,
      //      ),),
      //   actions: [
      //     if (notificationProvider.nombreNotificationsNonLues > 0)
      //       IconButton(
      //         icon: const Icon(IconsaxPlusBroken.tick_circle),
      //         onPressed: () {
      //           notificationProvider.marquerToutesCommeLues();
      //         },
      //         tooltip: 'Tout marquer comme lu',
      //       ),
      //     PopupMenuButton<String>(
      //       onSelected: (value) {
      //         if (value == 'simuler') {
      //           notificationProvider.simulerNouvelleNotification();
      //         }
      //       },
      //       itemBuilder: (context) => [
      //         const PopupMenuItem(
      //           value: 'simuler',
      //           child: ListTile(
      //             leading: Icon(IconsaxPlusBroken.notification),
      //             title: Text('Simuler nouvelle notification'),
      //           ),
      //         ),
      //       ],
      //       icon: const Icon(IconsaxPlusBroken.more),
      //     ),
      //   ],
      // ),
      body: Column(
        children: [
          // Statistiques en haut
          _buildStatsHeader(notificationProvider),
          
          // Filtres et recherche
          _buildFiltresEtRecherche(),
          
          // Liste des notifications
          Expanded(
            child: notificationProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : notifications.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: notifications.length,
                        itemBuilder: (context, index) {
                          final notification = notifications[index];
                          return _NotificationCard(notification: notification);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsHeader(NotificationProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colorScheme.primaryContainer),
      ),
      margin: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Badge notifications non lues
          _buildStatItem(
            'Non lues',
            provider.nombreNotificationsNonLues.toString(),
            Colors.red,
            IconsaxPlusBroken.notification_status,
          ),
          const SizedBox(width: 16),
          // Badge total
          _buildStatItem(
            'Total',
            provider.totalNotifications.toString(),
            context.colorScheme.primary,
            IconsaxPlusBroken.notification,
          ),
          const SizedBox(width: 16),
          // Pourcentage de lecture
          _buildStatItem(
            'Lues',
            '${provider.pourcentageNotificationsLues.toStringAsFixed(1)}%',
            Colors.green,
            IconsaxPlusBroken.tick_circle,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltresEtRecherche() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Barre de recherche
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Rechercher une notification...',
              prefixIcon: const Icon(IconsaxPlusBroken.search_normal_1),
              filled: true, // ✅ Active l'arrière-plan
              fillColor: Colors.grey.shade200, // ✅ Couleur de fond
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none, // ✅ Enlève la bordure si tu veux un style clean
              ),
            ),
          ),

          const SizedBox(height: 12),
          // Filtres
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filtres.length,
              itemBuilder: (context, index) {
                final filtre = _filtres[index];
                final isSelected = _filtreSelectionne == filtre;
                
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(_getFiltreLabel(filtre)),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _filtreSelectionne = filtre;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getFiltreLabel(String filtre) {
    switch (filtre) {
      case 'tous': return 'Tous';
      case 'rappel': return 'Rappels';
      case 'guide': return 'Guides';
      case 'alerte': return 'Alertes';
      case 'statut': return 'Statuts';
      case 'promotion': return 'Promotions';
      default: return filtre;
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            IconsaxPlusBroken.notification_bing,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucune alerte',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Vous serez notifié des mises à jour importantes',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  List<NotificationModel> _getNotificationsFiltrees(NotificationProvider provider) {
    var notifications = provider.filtrerParType(_filtreSelectionne);
    
    if (_searchController.text.isNotEmpty) {
      notifications = provider.rechercherNotifications(_searchController.text);
    }
    
    return notifications;
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationModel notification;

  const _NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    final notificationProvider = Provider.of<NotificationProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: notification.statutLu ? null : Colors.blue.shade50,
      child: ListTile(
        leading: _buildNotificationIcon(notification.type),
        title: Text(
          notification.contenu,
          style: TextStyle(
            fontWeight: notification.statutLu ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Text(
          _formatDate(notification.date),
          style: const TextStyle(fontSize: 12),
        ),
        trailing: !notification.statutLu
            ? Icon(
                IconsaxPlusBroken.eye,
                size: 16,
                color: Colors.blue,
              )
            : Icon(
                IconsaxPlusBroken.eye_slash,
                size: 16,
                color: Colors.grey,
              ),
        onTap: () {
          if (!notification.statutLu) {
            notificationProvider.marquerCommeLue(notification.id);
          }
          context.router.push(NotificationDetailRoute(notificationId: notification.id));
        },
        onLongPress: () {
          _showNotificationActions(context, notification);
        },
      ),
    );
  }

  Widget _buildNotificationIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'rappel':
        icon = IconsaxPlusBroken.clock;
        color = Colors.orange;
        break;
      case 'guide':
        icon = IconsaxPlusBroken.book_1;
        color = Colors.green;
        break;
      case 'alerte':
        icon = IconsaxPlusBroken.danger;
        color = Colors.red;
        break;
      case 'statut':
        icon = IconsaxPlusBroken.info_circle;
        color = Colors.blue;
        break;
      case 'promotion':
        icon = IconsaxPlusBroken.discount_shape;
        color = Colors.purple;
        break;
      default:
        icon = IconsaxPlusBroken.notification;
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  void _showNotificationActions(BuildContext context, NotificationModel notification) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(IconsaxPlusBroken.trash),
              title: const Text('Supprimer'),
              onTap: () {
                Navigator.pop(context);
                Provider.of<NotificationProvider>(context, listen: false)
                    .supprimerNotification(notification.id);
              },
            ),
            if (!notification.statutLu)
              ListTile(
                leading: const Icon(IconsaxPlusBroken.tick_circle),
                title: const Text('Marquer comme lu'),
                onTap: () {
                  Navigator.pop(context);
                  Provider.of<NotificationProvider>(context, listen: false)
                      .marquerCommeLue(notification.id);
                },
              ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inHours < 1) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inDays < 1) {
      return 'Il y a ${difference.inHours} h';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} j';
    } else {
      return 'Le ${date.day}/${date.month}/${date.year}';
    }
  }
}