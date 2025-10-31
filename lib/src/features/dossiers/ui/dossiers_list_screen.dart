// features/dossiers/ui/dossiers_list_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/dossiers/models/dossier_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/dossier_provider.dart';

@RoutePage()
class DossiersListScreen extends StatefulWidget {
  const DossiersListScreen({super.key});

  @override
  State<DossiersListScreen> createState() => _DossiersListScreenState();
}

class _DossiersListScreenState extends State<DossiersListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DossierProvider>().chargerDossiers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dossierProvider = Provider.of<DossierProvider>(context);
    final dossiers = _searchController.text.isEmpty
        ? dossierProvider.dossiers
        : dossierProvider.rechercherDossiers(_searchController.text);

    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   centerTitle: true, // 🟢 important !
      //   title: Text('Mes Dossiers',
      //      style: context.textTheme.titleLarge!.copyWith(
      //        fontSize: 20,
      //        color: context.colorScheme.primary,
      //      ),),
      //   actions: [
      //     IconButton(
      //       icon: const Icon(IconsaxPlusBroken.add),
      //       onPressed: () {
      //         context.router.push(const SoumettreDossierRoute());
      //       },
      //     ),
      //   ],
      // ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Rechercher un dossier...',
                filled: true, // ✅ Active l'arrière-plan
                fillColor: Colors.grey.shade200, // ✅ Couleur de fond
                prefixIcon: const Icon(IconsaxPlusBroken.search_normal_1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none, 
                ),
              ),
            ),
          ),
          // Liste des dossiers
          Expanded(
            child: dossierProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : dossiers.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: dossiers.length,
                        itemBuilder: (context, index) {
                          final dossier = dossiers[index];
                          return _DossierCard(dossier: dossier);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            IconsaxPlusBroken.document_upload,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucun dossier',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Commencez par soumettre votre premier dossier',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.router.push(const SoumettreDossierRoute());
            },
            icon: const Icon(IconsaxPlusBroken.add),
            label: const Text('Nouveau dossier'),
          ),
        ],
      ),
    );
  }
}

class _DossierCard extends StatelessWidget {
  final Dossier dossier;

  const _DossierCard({required this.dossier});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: _buildStatutIcon(dossier.statut),
        title: Text(
          dossier.titre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  IconsaxPlusBroken.category,
                  size: 12,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  'Type: ${dossier.type}',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Icon(
                  IconsaxPlusBroken.calendar,
                  size: 12,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  'Créé le: ${_formatDate(dossier.dateCreation)}',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 4),
            _buildStatutChip(dossier.statut),
          ],
        ),
        trailing: const Icon(IconsaxPlusBroken.arrow_right_3, size: 16),
        onTap: () {
          context.router.push(DossierDetailRoute(dossierId: dossier.id));
        },
      ),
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
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildStatutChip(String statut) {
    IconData icon;
    Color backgroundColor;
    Color textColor;
    String text;

    switch (statut) {
      case 'valide':
        icon = IconsaxPlusBroken.tick_circle;
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        text = 'Validé';
        break;
      case 'rejete':
        icon = IconsaxPlusBroken.close_circle;
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade800;
        text = 'Rejeté';
        break;
      case 'en_cours':
        icon = IconsaxPlusBroken.clock;
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade800;
        text = 'En cours';
        break;
      default:
        icon = IconsaxPlusBroken.timer;
        backgroundColor = Colors.grey.shade100;
        textColor = Colors.grey.shade800;
        text = 'En attente';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: textColor,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}