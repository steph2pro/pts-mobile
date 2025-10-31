// features/dossiers/ui/dossier_detail_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/dossier_provider.dart';
import '../models/dossier_models.dart';

@RoutePage()
class DossierDetailScreen extends StatefulWidget {
  final String dossierId;

  const DossierDetailScreen({super.key, @PathParam('dossierId') required this.dossierId});

  @override
  State<DossierDetailScreen> createState() => _DossierDetailScreenState();
}

class _DossierDetailScreenState extends State<DossierDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final dossierProvider = Provider.of<DossierProvider>(context);
    final dossier = dossierProvider.dossiers.firstWhere(
      (d) => d.id == widget.dossierId,
      orElse: () => Dossier(
        id: '',
        titre: 'Dossier non trouvé',
        type: '',
        statut: '',
        dateCreation: DateTime.now(),
        dateDerniereMaj: DateTime.now(),
        clientId: '',
        traiteurId: '',
        conseillerId: '',
      ),
    );

    final etapes = dossierProvider.getEtapesPourDossier(widget.dossierId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Détail du dossier',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 20,
             color: context.colorScheme.primary,
           ),),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Carte d'information du dossier
            _buildInfoCarte(dossier),
            const SizedBox(height: 24),

            // Timeline des étapes
            Row(
              children: [
                Icon(
                  IconsaxPlusBroken.clock,
                  color: context.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Suivi du dossier',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTimeline(etapes),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCarte(Dossier dossier) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildStatutIcon(dossier.statut),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    dossier.titre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Type', dossier.type, IconsaxPlusBroken.category),
            _buildInfoRow('Statut', _getStatutText(dossier.statut), _getStatutIcon(dossier.statut)),
            _buildInfoRow('Date de création', _formatDate(dossier.dateCreation), IconsaxPlusBroken.calendar),
            _buildInfoRow('Dernière mise à jour', _formatDate(dossier.dateDerniereMaj), IconsaxPlusBroken.calendar_edit),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.grey.shade600,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(List<Etape> etapes) {
    return Column(
      children: etapes.asMap().entries.map((entry) {
        final index = entry.key;
        final etape = entry.value;
        final isLast = index == etapes.length - 1;

        return _buildTimelineStep(
          etape: etape,
          isLast: isLast,
          isActive: etape.statut == 'en_cours',
          isCompleted: etape.statut == 'termine',
        );
      }).toList(),
    );
  }

  Widget _buildTimelineStep({
    required Etape etape,
    required bool isLast,
    required bool isActive,
    required bool isCompleted,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ligne verticale et point
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? Colors.green
                    : isActive
                        ? Colors.orange
                        : Colors.grey.shade400,
              ),
              child: Icon(
                isCompleted
                    ? IconsaxPlusBroken.tick_circle
                    : isActive
                        ? IconsaxPlusBroken.clock
                        : IconsaxPlusBroken.timer,
                size: 14,
                color: Colors.white,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),

        // Contenu de l'étape
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isActive ? Colors.orange.shade50 : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isActive ? Colors.orange.shade200 : Colors.grey.shade200,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _getEtapeIcon(etape.nom),
                      size: 16,
                      color: isActive ? Colors.orange.shade800 : Colors.grey.shade800,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        etape.nom,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isActive ? Colors.orange.shade800 : Colors.grey.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  etape.description,
                  style: TextStyle(
                    color: isActive ? Colors.orange.shade700 : Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      IconsaxPlusBroken.calendar,
                      size: 12,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Du ${_formatDate(etape.dateDebut)}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      IconsaxPlusBroken.arrow_right_3,
                      size: 12,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Au ${_formatDate(etape.dateFin)}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatutIcon(String statut) {
    IconData icon;
    Color color;

    switch (statut) {
      case 'valide':
        icon = IconsaxPlusBroken.tick_circle;
        color = Colors.green;
        break;
      case 'rejete':
        icon = IconsaxPlusBroken.close_circle;
        color = Colors.red;
        break;
      case 'en_cours':
        icon = IconsaxPlusBroken.clock;
        color = Colors.orange;
        break;
      default:
        icon = IconsaxPlusBroken.timer;
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  IconData _getStatutIcon(String statut) {
    switch (statut) {
      case 'valide':
        return IconsaxPlusBroken.tick_circle;
      case 'rejete':
        return IconsaxPlusBroken.close_circle;
      case 'en_cours':
        return IconsaxPlusBroken.clock;
      default:
        return IconsaxPlusBroken.timer;
    }
  }

  IconData _getEtapeIcon(String nomEtape) {
    if (nomEtape.toLowerCase().contains('soumission')) {
      return IconsaxPlusBroken.document_upload;
    } else if (nomEtape.toLowerCase().contains('vérification') || nomEtape.toLowerCase().contains('analyse')) {
      return IconsaxPlusBroken.search_status;
    } else if (nomEtape.toLowerCase().contains('traitement') || nomEtape.toLowerCase().contains('administratif')) {
      return IconsaxPlusBroken.document_text;
    } else if (nomEtape.toLowerCase().contains('décision')) {
      return IconsaxPlusBroken.like_shapes;
    } else {
      return IconsaxPlusBroken.document;
    }
  }

  String _getStatutText(String statut) {
    switch (statut) {
      case 'valide':
        return 'Validé';
      case 'rejete':
        return 'Rejeté';
      case 'en_cours':
        return 'En cours de traitement';
      case 'en_attente':
        return 'En attente';
      default:
        return statut;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}