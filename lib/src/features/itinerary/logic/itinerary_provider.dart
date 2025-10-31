// providers/itinerary_provider.dart
import 'package:flutter/foundation.dart';
import '../models/itinerary_model.dart';

class ItineraryProvider with ChangeNotifier {
  List<Itinerary> _previousItineraries = [];
  TravelPreferences? _travelPreferences;
  FoodPreferences? _foodPreferences;

  List<Itinerary> get previousItineraries => _previousItineraries;
  TravelPreferences? get travelPreferences => _travelPreferences;
  FoodPreferences? get foodPreferences => _foodPreferences;

  ItineraryProvider() {
    _loadMockData();
  }

  void _loadMockData() {
    // Données fictives pour les itinéraires précédents
    _previousItineraries = [
      Itinerary(
        id: '1',
        title: 'Issuance of \$1 Lentee',
        location: '\$ headquarters',
        description: '\$ they have the right',
        points: 2,
        hours: 186,
        createdAt: DateTime.now().subtract(Duration(days: 30)),
      ),
      Itinerary(
        id: '2',
        title: 'Year of Odyssey',
        location: '\$ release location',
        description: '\$ new launch target',
        points: 4,
        hours: 357,
        createdAt: DateTime.now().subtract(Duration(days: 15)),
      ),
    ];

    // Préférences de voyage par défaut
    _travelPreferences = TravelPreferences(
      name: '5 Girls Trip to Minerals National park',
      time: 'Not set',
      travelDate: DateTime(2024, 10, 4),
      adults: 4,
      children: 2,
      infants: 1,
    );

    // Préférences alimentaires par défaut
    _foodPreferences = FoodPreferences(
      dietPreferences: ['Vegetarian', 'Non-vegetarian'],
      cuisineTypes: ['Local/London Traditional', 'Italian', 'Chinese', 'Korean'],
      specialInterests: ['Healthy/Organic', 'Dining', 'Street Food', 'BBQ/Grilling'],
    );
    
    // ... code précédent ...

    // Préférences hôtel par défaut
    _hotelPreferences = HotelPreferences(
      ratings: ['3 star', '5 star'],
      hotelTypes: ['Luxury', 'Boutique', 'Resort'],
      otherInterest: null,
    );

    // Préférences budget par défaut
    _budgetPreferences = BudgetPreferences(
      tourBudget: '\$3000 - \$5000',
      shoppingBudget: 'Above \$100',
      otherInterest: null,
    );

    // Préférences transport par défaut
    _transportPreferences = TransportPreferences(
      transportModes: ['Car/Rental', 'Taxi/Cab', 'Train'],
      rentalPreference: 'With driver',
      otherInterest: null,
    );
  }

  void updateTravelPreferences(TravelPreferences preferences) {
    _travelPreferences = preferences;
    notifyListeners();
  }

  void updateFoodPreferences(FoodPreferences preferences) {
    _foodPreferences = preferences;
    notifyListeners();
  }
  
    // ... code précédent ...
  
  HotelPreferences? _hotelPreferences;
  BudgetPreferences? _budgetPreferences;
  TransportPreferences? _transportPreferences;

  HotelPreferences? get hotelPreferences => _hotelPreferences;
  BudgetPreferences? get budgetPreferences => _budgetPreferences;
  TransportPreferences? get transportPreferences => _transportPreferences;


  void updateHotelPreferences(HotelPreferences preferences) {
    _hotelPreferences = preferences;
    notifyListeners();
  }

  void updateBudgetPreferences(BudgetPreferences preferences) {
    _budgetPreferences = preferences;
    notifyListeners();
  }

  void updateTransportPreferences(TransportPreferences preferences) {
    _transportPreferences = preferences;
    notifyListeners();
  }

  CompleteTravelPreferences getCompletePreferences() {
    return CompleteTravelPreferences(
      basicInfo: _travelPreferences!,
      foodPreferences: _foodPreferences!,
      hotelPreferences: _hotelPreferences!,
      budgetPreferences: _budgetPreferences!,
      transportPreferences: _transportPreferences!,
    );
  }
}


