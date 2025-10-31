// features/dossiers/ui/soumettre_dossier_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/documents/models/document_models.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import '../logic/dossier_provider.dart';
import '../models/dossier_models.dart';

@RoutePage()
class SoumettreDossierScreen extends StatefulWidget {
  const SoumettreDossierScreen({super.key});

  @override
  State<SoumettreDossierScreen> createState() => _SoumettreDossierScreenState();
}

class _SoumettreDossierScreenState extends State<SoumettreDossierScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titreController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _typeSelectionne = 'Visa';
  final List<Document> _documents = [];

  final List<String> _typesDossier = [
    'Visa',
    'Étudiant',
    'Immigration',
    'Tourisme',
    'Affaires'
  ];

  @override
  void dispose() {
    _titreController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dossierProvider = Provider.of<DossierProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Soumettre un dossier',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 20,
             color: context.colorScheme.primary,
           ),),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    IconsaxPlusBroken.document_upload,
                    color: context.colorScheme.primary,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Informations du dossier',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              // Titre du dossier
              Row(
                children: [
                  Icon(
                    IconsaxPlusBroken.edit_2,
                    color: Colors.grey,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  const Text('Titre du dossier', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 4),
              TextFormField(
                controller: _titreController,
                decoration: InputDecoration(
                  hintText: 'Ex: Dossier Visa France',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez saisir un titre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Type de dossier
              Row(
                children: [
                  Icon(
                    IconsaxPlusBroken.category,
                    color: Colors.grey,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  const Text('Type de dossier', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 4),
              DropdownButtonFormField<String>(
                value: _typeSelectionne,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: _typesDossier.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _typeSelectionne = newValue!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Description
              Row(
                children: [
                  Icon(
                    IconsaxPlusBroken.note_text,
                    color: Colors.grey,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  const Text('Description', style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 4),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Description du dossier...',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Section documents
              _buildDocumentsSection(),
              const SizedBox(height: 32),

              // Bouton de soumission
              ElevatedButton(
                onPressed: dossierProvider.isLoading
                    ? null
                    : () async {
                        if (_formKey.currentState!.validate()) {
                          final request = DossierRequest(
                            titre: _titreController.text,
                            type: _typeSelectionne,
                            documents: _documents,
                          );

                          final success = await dossierProvider.soumettreDossier(request);
                          
                          if (success && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Dossier soumis avec succès!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                            context.router.pop();
                          } else if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(dossierProvider.error ?? 'Erreur lors de la soumission'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colorScheme.primary,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: dossierProvider.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            IconsaxPlusBroken.send_2,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Soumettre le dossier',
                            style: TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              IconsaxPlusBroken.document,
              color: context.colorScheme.primary,
              size: 20,
            ),
            const SizedBox(width: 8),
            const Text(
              'Documents à joindre',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Ajoutez les documents nécessaires pour votre dossier',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        
        // Liste des documents
        if (_documents.isNotEmpty) ...[
          ..._documents.map((document) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: _getDocumentIcon(document.type),
              title: Text(
                document.nomFichier,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                '${document.type} • ${_formatDate(document.dateUpload)}',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: IconButton(
                icon: const Icon(IconsaxPlusBroken.trash, color: Colors.red),
                onPressed: () {
                  setState(() {
                    _documents.remove(document);
                  });
                },
              ),
            ),
          )).toList(),
          const SizedBox(height: 16),
        ] else ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    IconsaxPlusBroken.info_circle,
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Aucun document ajouté. Cliquez sur "Ajouter un document" pour commencer.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Boutons d'action pour les documents
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  _ajouterDocumentFictif('PDF');
                },
                icon: const Icon(IconsaxPlusBroken.document_upload, color: Colors.red),
                label: const Text('Ajouter PDF'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  foregroundColor: Colors.black87,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  _ajouterDocumentFictif('Image');
                },
                icon: const Icon(IconsaxPlusBroken.gallery, color: Colors.green),
                label: const Text('Ajouter Image'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  foregroundColor: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _getDocumentIcon(String type) {
    switch (type.toLowerCase()) {
      case 'pdf':
        return const Icon(IconsaxPlusBroken.document_text, color: Colors.red, size: 30);
      case 'image':
        return const Icon(IconsaxPlusBroken.gallery, color: Colors.green, size: 30);
      case 'word':
        return const Icon(IconsaxPlusBroken.document_upload, color: Colors.blue, size: 30);
      default:
        return const Icon(IconsaxPlusBroken.document, color: Colors.grey, size: 30);
    }
  }

  void _ajouterDocumentFictif(String type) {
    final extension = type == 'PDF' ? 'pdf' : 'jpg';
    final document = Document(
      id: 'doc_${_documents.length + 1}',
      nomFichier: 'Document_${_documents.length + 1}.$extension',
      url: 'https://exemple.com/document_${_documents.length + 1}.$extension',
      type: type,
      dateUpload: DateTime.now(),
      proprietaireId: 'user_123', // ID fictif de l'utilisateur
    );
    
    setState(() {
      _documents.add(document);
    });

    // Message de confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              IconsaxPlusBroken.tick_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Text('Document ${document.nomFichier} ajouté'),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}