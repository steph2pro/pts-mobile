// features/messagerie/ui/conversations_list_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/auth/models/auth_models.dart';
import 'package:ptsmobile/src/features/messagerie/models/message_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/messagerie_provider.dart';

@RoutePage()
class ConversationsListScreen extends StatefulWidget {
  const ConversationsListScreen({super.key});

  @override
  State<ConversationsListScreen> createState() => _ConversationsListScreenState();
}

class _ConversationsListScreenState extends State<ConversationsListScreen> {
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
    final conversations = _searchController.text.isEmpty
        ? messagerieProvider.conversations
        : messagerieProvider.rechercherConversations(_searchController.text);

    return Scaffold(
      // appBar: AppBar(
      //   automaticallyImplyLeading: false, 
      //   centerTitle: true, // 🟢 important !
      //   title: Text('Messagerie',
      //      style: context.textTheme.titleLarge!.copyWith(
      //        fontSize: 20,
      //        color: context.colorScheme.primary,
      //      ),),
      //   actions: [
      //     IconButton(
      //       icon: const Icon(IconsaxPlusBroken.message_add_1),
      //       onPressed: () {
      //         context.router.push(const NouvelleConversationRoute());
      //       },
      //       tooltip: 'Nouvelle conversation',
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
                hintText: 'Rechercher une conversation...',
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
          // Liste des conversations
          Expanded(
            child: messagerieProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : conversations.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: conversations.length,
                        itemBuilder: (context, index) {
                          final conversation = conversations[index];
                          final traiteur = _getTraiteurForConversation(
                            conversation, 
                            messagerieProvider.traiteursDisponibles
                          );
                          
                          return _ConversationCard(
                            conversation: conversation,
                            traiteur: traiteur,
                          );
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
            IconsaxPlusBroken.messages_2,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucune conversation',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Commencez une nouvelle conversation avec un traiteur',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.router.push(const NouvelleConversationRoute());
            },
            icon: const Icon(IconsaxPlusBroken.message_add_1),
            label: const Text('Nouvelle conversation'),
          ),
        ],
      ),
    );
  }

  User _getTraiteurForConversation(Conversation conversation, List<User> traiteurs) {
    final traiteurId = conversation.participants.firstWhere(
      (id) => id.startsWith('traiteur'),
      orElse: () => '',
    );
    
    return traiteurs.firstWhere(
      (traiteur) => traiteur.id == traiteurId,
      orElse: () => User(
        id: '',
        nom: 'Traiteur',
        prenom: 'Inconnu',
        email: '',
        motDePasse: '',
        role: 'traiteur',
        statut: 'actif',
        dateCreation: DateTime.now(),
      ),
    );
  }
}

class _ConversationCard extends StatelessWidget {
  final Conversation conversation;
  final User traiteur;

  const _ConversationCard({
    required this.conversation,
    required this.traiteur,
  });

  @override
  Widget build(BuildContext context) {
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
        subtitle: const Text(
          'Dernier message...',
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '12:30',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 4),
            Icon(
              IconsaxPlusBroken.clock,
              size: 16,
              color: Colors.green,
            ),
          ],
        ),
        onTap: () {
          context.router.push(
            ConversationDetailRoute(conversationId: conversation.id),
          );
        },
      ),
    );
  }
}