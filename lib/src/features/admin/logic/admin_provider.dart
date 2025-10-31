
import 'package:flutter/foundation.dart';
import 'package:ptsmobile/src/datasource/admin_api.dart';

import '../../auth/models/auth_models.dart';
import '../../statistique/models/stats_models.dart';

class AdminProvider with ChangeNotifier {
  final AdminApi _adminApi;
  List<User> _utilisateurs = [];
  Statistique? _statistiques;
  bool _isLoading = false;

  AdminProvider({required AdminApi adminApi}) : _adminApi = adminApi;

  Future<void> chargerUtilisateurs() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _utilisateurs = await _adminApi.getUtilisateurs();
    } catch (e) {
      throw e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> chargerStatistiques() async {
    // Implémentation chargement statistiques
  }
}