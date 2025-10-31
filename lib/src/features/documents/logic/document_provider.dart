
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:ptsmobile/src/datasource/document_api.dart';

import '../models/document_models.dart';

class DocumentProvider with ChangeNotifier {
  final DocumentApi _documentApi;
  List<Document> _documents = [];
  bool _isUploading = false;

  DocumentProvider({required DocumentApi documentApi}) : _documentApi = documentApi;

  Future<void> uploadDocument(File file, String dossierId) async {
    _isUploading = true;
    notifyListeners();
    
    try {
      final document = await _documentApi.uploadDocument(file, dossierId);
      _documents.add(document);
    } catch (e) {
      throw e;
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }

  Future<void> chargerDocumentsDossier(String dossierId) async {
    // Implémentation chargement documents
  }
}