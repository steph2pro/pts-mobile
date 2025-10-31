// features/messagerie/ui/nouvelle_conversation_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/messagerie_provider.dart';

@RoutePage()
class NouvelleConversationScreen extends StatefulWidget {
  const NouvelleConversationScreen({super.key});

  @override
  State<NouvelleConversationScreen> createState() => _NouvelleConversationScreenState();
}

class _NouvelleConversationScreenState extends State<NouvelleConversationScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MessagerieProvider>().chargerConversations();
    });
  }

  @override
  Widget build(BuildContext context) {
    final messagerieProvider = Provider.of<MessagerieProvider>(context);
    final traiteurs = messagerieProvider.traiteursDisponibles;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Nouvelle conversation',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 20,
             color: context.colorScheme.primary,
           ),),
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Rechercher un traiteur...',
                prefixIcon: const Icon(IconsaxPlusBroken.search_normal_1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          // Liste des traiteurs
          Expanded(
            child: messagerieProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : traiteurs.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: traiteurs.length,
                        itemBuilder: (context, index) {
                          final traiteur = traiteurs[index];
                          return _TraiteurCard(traiteur: traiteur);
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
            IconsaxPlusBroken.profile_2user,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucun traiteur disponible',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tous nos traiteurs sont actuellement occupés',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _TraiteurCard extends StatelessWidget {
  final User traiteur;

  const _TraiteurCard({required this.traiteur});

  @override
  Widget build(BuildContext context) {
    final messagerieProvider = Provider.of<MessagerieProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: context.colorScheme.primary,
          child: Icon(
            IconsaxPlusBroken.profile_circle,
            color: Colors.white,
          ),
        ),
        title: Text(
          '${traiteur.prenom} ${traiteur.nom}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(traiteur.email),
        trailing: const Icon(IconsaxPlusBroken.message),
        onTap: () async {
          final nouvelleConversation = await messagerieProvider.demarrerConversation(
            dossierId: '1', // ID fictif du dossier
            traiteurId: traiteur.id,
            clientId: 'client1',
          );

          if (nouvelleConversation != null && context.mounted) {
            context.router.push(
              ConversationDetailRoute(conversationId: nouvelleConversation.id),
            );
          }
        },
      ),
    );
  }
}