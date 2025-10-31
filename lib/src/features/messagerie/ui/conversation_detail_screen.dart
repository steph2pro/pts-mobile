// features/messagerie/ui/conversation_detail_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/messagerie/models/message_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/messagerie_provider.dart';

@RoutePage()
class ConversationDetailScreen extends StatefulWidget {
  final String conversationId;

  const ConversationDetailScreen({
    super.key,
    @PathParam('conversationId') required this.conversationId,
  });

  @override
  State<ConversationDetailScreen> createState() => _ConversationDetailScreenState();
}

class _ConversationDetailScreenState extends State<ConversationDetailScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MessagerieProvider>().chargerMessages(widget.conversationId);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final messagerieProvider = Provider.of<MessagerieProvider>(context);
    final messages = messagerieProvider.messages;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Marie Dupont',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 20,
             color: context.colorScheme.onSurface,
           ),
            ),
            Text(
              'En ligne',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 12,
             color: context.colorScheme.secondary,
           ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.call),
            onPressed: () {
              // Fonctionnalité d'appel vocal
              _showVoiceCallDialog();
            },
          ),
          IconButton(
            icon: const Icon(IconsaxPlusBroken.document_upload),
            onPressed: () {
              // Fonctionnalité d'envoi de fichier
              _showFileAttachmentDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Liste des messages
          Expanded(
            child: messagerieProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      final isMe = message.expediteurId == 'client1';
                      
                      return _MessageBubble(
                        message: message,
                        isMe: isMe,
                      );
                    },
                  ),
          ),
          // Zone de saisie
          _buildMessageInput(messagerieProvider),
        ],
      ),
    );
  }

  Widget _buildMessageInput(MessagerieProvider messagerieProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Bouton pièce jointe
          IconButton(
            icon: const Icon(IconsaxPlusBroken.document_upload),
            onPressed: () {
              _showFileAttachmentDialog();
            },
          ),
          // Bouton microphone
          IconButton(
            icon: const Icon(IconsaxPlusBroken.microphone_2),
            onPressed: () {
              _showVoiceRecordDialog();
            },
          ),
          // Champ de texte
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Tapez votre message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              maxLines: null,
            ),
          ),
          // Bouton d'envoi
          IconButton(
            icon: Icon(
              IconsaxPlusBroken.send_2,
              color: context.colorScheme.primary,
            ),
            onPressed: messagerieProvider.isLoading
                ? null
                : () async {
                    if (_messageController.text.trim().isNotEmpty) {
                      await messagerieProvider.envoyerMessage(
                        conversationId: widget.conversationId,
                        contenu: _messageController.text.trim(),
                        expediteurId: 'client1',
                        destinataireId: 'traiteur1',
                      );
                      _messageController.clear();
                    }
                  },
          ),
        ],
      ),
    );
  }

  void _showVoiceCallDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Appel vocal'),
        content: const Text('Fonctionnalité d\'appel vocal à venir...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showVoiceRecordDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enregistrement vocal'),
        content: const Text('Fonctionnalité d\'enregistrement vocal à venir...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showFileAttachmentDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(IconsaxPlusBroken.gallery),
              title: const Text('Galerie photos'),
              onTap: () {
                Navigator.pop(context);
                // Implémentation de la sélection d'image
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusBroken.document),
              title: const Text('Fichiers'),
              onTap: () {
                Navigator.pop(context);
                // Implémentation de la sélection de fichier
              },
            ),
            ListTile(
              leading: const Icon(IconsaxPlusBroken.camera),
              title: const Text('Appareil photo'),
              onTap: () {
                Navigator.pop(context);
                // Implémentation de la prise de photo
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final Message message;
  final bool isMe;

  const _MessageBubble({
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: const Icon(IconsaxPlusBroken.profile_circle, size: 16),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isMe 
                    ? context.colorScheme.primary
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.contenu,
                    style: TextStyle(
                      color: isMe ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(message.dateEnvoi),
                    style: TextStyle(
                      color: isMe ? Colors.white70 : Colors.grey.shade600,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isMe) ...[
            const SizedBox(width: 8),
            Icon(
              message.statutLu ? IconsaxPlusBroken.tick_circle : IconsaxPlusBroken.tick_square,
              size: 16,
              color: message.statutLu ? Colors.blue : Colors.grey,
            ),
          ],
        ],
      ),
    );
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}