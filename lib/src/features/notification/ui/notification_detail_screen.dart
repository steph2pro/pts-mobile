// features/notifications/ui/notification_detail_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/notification_provider.dart';
import '../models/notification_models.dart';

@RoutePage()
class NotificationDetailScreen extends StatefulWidget {
  final String notificationId;

  const NotificationDetailScreen({
    super.key,
    @PathParam('notificationId') required this.notificationId,
  });

  @override
  State<NotificationDetailScreen> createState() => _NotificationDetailScreenState();
}

class _NotificationDetailScreenState extends State<NotificationDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Marquer la notification comme lue quand on ouvre les détails
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<NotificationProvider>();
      provider.marquerCommeLue(widget.notificationId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final notificationProvider = Provider.of<NotificationProvider>(context);
    final notification = notificationProvider.notifications.firstWhere(
      (n) => n.id == widget.notificationId,
      orElse: () => NotificationModel(
        id: '',
        type: 'inconnu',
        contenu: 'Notification non trouvée',
        date: DateTime.now(),
        destinataireId: '',
        statutLu: true,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _getTitleByType(notification.type),
          style: context.textTheme.titleLarge!.copyWith(
            fontSize: 20,
            color: context.colorScheme.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.trash),
            onPressed: () {
              _showDeleteDialog(context, notification);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête avec icône et type
            _buildNotificationHeader(notification),
            
            const SizedBox(height: 24),
            
            // Contenu de la notification
            _buildNotificationContent(notification),
            
            const SizedBox(height: 32),
            
            // Actions supplémentaires
            _buildNotificationActions(notification),
            
            const SizedBox(height: 20),
            
            // Métadonnées
            _buildNotificationMetadata(notification),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationHeader(NotificationModel notification) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getColorByType(notification.type).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _getIconByType(notification.type),
            color: _getColorByType(notification.type),
            size: 28,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getTypeLabel(notification.type),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _getTitleByType(notification.type),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationContent(NotificationModel notification) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            notification.contenu,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          
          // Actions contextuelles selon le type
          if (notification.type == 'rappel')
            _buildRappelActions()
          else if (notification.type == 'guide')
            _buildGuideActions()
          else if (notification.type == 'alerte')
            _buildAlerteActions(),
        ],
      ),
    );
  }

  Widget _buildRappelActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              IconsaxPlusBroken.clock,
              color: Colors.blue,
              size: 18,
            ),
            const SizedBox(width: 8),
            const Text(
              'Actions recommandées:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.document, size: 16),
              label: const Text('Compléter le dossier'),
              onPressed: () {
                // Navigation vers la complétion du dossier
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Redirection vers les dossiers...')),
                );
              },
            ),
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.calendar_add, size: 16),
              label: const Text('Planifier un rappel'),
              onPressed: () {
                _showRappelDialog();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGuideActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              IconsaxPlusBroken.book_1,
              color: Colors.green,
              size: 18,
            ),
            const SizedBox(width: 8),
            const Text(
              'Ressources disponibles:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.document_download, size: 16),
              label: const Text('Télécharger le guide'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Téléchargement du guide...')),
                );
              },
            ),
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.document_forward, size: 16),
              label: const Text('Voir les étapes'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Affichage des étapes...')),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAlerteActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              IconsaxPlusBroken.danger,
              color: Colors.red,
              size: 18,
            ),
            const SizedBox(width: 8),
            const Text(
              'Actions urgentes:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.tick_circle, size: 16),
              label: const Text('Confirmer présence'),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Confirmation envoyée')),
                );
              },
            ),
            ActionChip(
              avatar: Icon(IconsaxPlusBroken.calendar_edit, size: 16),
              label: const Text('Reporter rendez-vous'),
              onPressed: () {
                _showReporterDialog();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNotificationActions(NotificationModel notification) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(IconsaxPlusBroken.send_2),
            label: const Text('Partager'),
            onPressed: () {
              _shareNotification(notification);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            icon: const Icon(IconsaxPlusBroken.archive),
            label: const Text('Archiver'),
            onPressed: () {
              _archiveNotification(notification);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationMetadata(NotificationModel notification) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                IconsaxPlusBroken.info_circle,
                color: Colors.grey.shade700,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Informations',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildMetadataItem('Reçue le', _formatDetailedDate(notification.date), IconsaxPlusBroken.calendar),
          _buildMetadataItem('Type', _getTypeLabel(notification.type), _getIconByType(notification.type)),
          _buildMetadataItem('Statut', notification.statutLu ? 'Lu' : 'Non lu', 
              notification.statutLu ? IconsaxPlusBroken.tick_circle : IconsaxPlusBroken.clock),
          _buildMetadataItem('ID', notification.id, IconsaxPlusBroken.document),
        ],
      ),
    );
  }

  Widget _buildMetadataItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.grey.shade600,
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 70,
            child: Text(
              '$label :',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires
  String _getTypeLabel(String type) {
    switch (type) {
      case 'rappel': return 'Rappel';
      case 'guide': return 'Guide';
      case 'alerte': return 'Alerte';
      case 'statut': return 'Mise à jour';
      case 'promotion': return 'Promotion';
      default: return 'Notification';
    }
  }

  String _getTitleByType(String type) {
    switch (type) {
      case 'rappel': return 'Rappel important';
      case 'guide': return 'Nouveau guide';
      case 'alerte': return 'Alerte urgente';
      case 'statut': return 'Mise à jour de statut';
      case 'promotion': return 'Offre spéciale';
      default: return 'Notification';
    }
  }

  IconData _getIconByType(String type) {
    switch (type) {
      case 'rappel': return IconsaxPlusBroken.clock;
      case 'guide': return IconsaxPlusBroken.book_1;
      case 'alerte': return IconsaxPlusBroken.danger;
      case 'statut': return IconsaxPlusBroken.info_circle;
      case 'promotion': return IconsaxPlusBroken.discount_shape;
      default: return IconsaxPlusBroken.notification;
    }
  }

  Color _getColorByType(String type) {
    switch (type) {
      case 'rappel': return Colors.orange;
      case 'guide': return Colors.green;
      case 'alerte': return Colors.red;
      case 'statut': return Colors.blue;
      case 'promotion': return Colors.purple;
      default: return Colors.grey;
    }
  }

  String _formatDetailedDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} à ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _showDeleteDialog(BuildContext context, NotificationModel notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(IconsaxPlusBroken.trash, color: Colors.red),
            SizedBox(width: 8),
            Text('Supprimer la notification'),
          ],
        ),
        content: const Text('Voulez-vous vraiment supprimer cette notification ? Cette action est irréversible.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<NotificationProvider>().supprimerNotification(notification.id);
              context.router.pop(); // Retour à la liste
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _showRappelDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(IconsaxPlusBroken.calendar_add),
            SizedBox(width: 8),
            Text('Planifier un rappel'),
          ],
        ),
        content: const Text('Choisissez la date et l\'heure pour le rappel :'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Rappel planifié avec succès')),
              );
            },
            child: const Text('Planifier'),
          ),
        ],
      ),
    );
  }

  void _showReporterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(IconsaxPlusBroken.calendar_edit),
            SizedBox(width: 8),
            Text('Reporter le rendez-vous'),
          ],
        ),
        content: const Text('Veuillez choisir une nouvelle date pour votre rendez-vous.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demande de report envoyée')),
              );
            },
            child: const Text('Reporter'),
          ),
        ],
      ),
    );
  }

  void _shareNotification(NotificationModel notification) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Partage de la notification: ${notification.contenu}'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  void _archiveNotification(NotificationModel notification) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification archivée')),
    );
  }
}