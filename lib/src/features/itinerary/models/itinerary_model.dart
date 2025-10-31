// models/itinerary_model.dart
class Itinerary {
  final String id;
  final String title;
  final String location;
  final String description;
  final int points;
  final int hours;
  final DateTime createdAt;

  Itinerary({
    required this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.points,
    required this.hours,
    required this.createdAt,
  });
}

class TravelPreferences {
  final String name;
  final String time;
  final DateTime travelDate;
  final int adults;
  final int children;
  final int infants;

  TravelPreferences({
    required this.name,
    required this.time,
    required this.travelDate,
    required this.adults,
    required this.children,
    required this.infants,
  });
}

class FoodPreferences {
  final List<String> dietPreferences;
  final List<String> cuisineTypes;
  final List<String> specialInterests;

  FoodPreferences({
    required this.dietPreferences,
    required this.cuisineTypes,
    required this.specialInterests,
  });
}
// models/itinerary_model.dart
class HotelPreferences {
  final List<String> ratings;
  final List<String> hotelTypes;
  final String? otherInterest;

  HotelPreferences({
    required this.ratings,
    required this.hotelTypes,
    this.otherInterest,
  });
}

class BudgetPreferences {
  final String tourBudget;
  final String shoppingBudget;
  final String? otherInterest;

  BudgetPreferences({
    required this.tourBudget,
    required this.shoppingBudget,
    this.otherInterest,
  });
}

class TransportPreferences {
  final List<String> transportModes;
  final String rentalPreference;
  final String? otherInterest;

  TransportPreferences({
    required this.transportModes,
    required this.rentalPreference,
    this.otherInterest,
  });
}

// Mettre à jour TravelPreferences pour inclure tous les préférences
class CompleteTravelPreferences {
  final TravelPreferences basicInfo;
  final FoodPreferences foodPreferences;
  final HotelPreferences hotelPreferences;
  final BudgetPreferences budgetPreferences;
  final TransportPreferences transportPreferences;

  CompleteTravelPreferences({
    required this.basicInfo,
    required this.foodPreferences,
    required this.hotelPreferences,
    required this.budgetPreferences,
    required this.transportPreferences,
  });
}