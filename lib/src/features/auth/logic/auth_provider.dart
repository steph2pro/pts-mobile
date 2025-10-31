
import 'package:flutter/foundation.dart';
import 'package:ptsmobile/src/datasource/auth_api.dart';

import '../models/auth_models.dart';

class AuthProvider with ChangeNotifier {
  final AuthApi _authApi;
  User? _currentUser;
  bool _isLoading = false;

  AuthProvider({required AuthApi authApi}) : _authApi = authApi;

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  // Méthodes
  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await _authApi.login(LoginRequest(
        email: email, 
        motDePasse: password
      ));
      _currentUser = response.utilisateur;
      // Sauvegarder le token
    } catch (e) {
      throw e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String nom, String prenom, String email, String password) async {
    // Implémentation similaire
  }

  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }
}