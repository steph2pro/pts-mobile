// features/content_presentation/logic/destination_provider.dart
import 'package:flutter/foundation.dart';
import '../models/destination_model.dart';

class DestinationProvider with ChangeNotifier {
  final List<Destination> _destinations = [
    Destination(
      id: '1',
      name: 'Sigiriya Mountain',
      location: 'Matale, Sri Lanka',
      description:
          'Sigiriya Rock, located in Matale, central Sri Lanka, is an ancient fortress and palace complex perched atop a massive 200-meter-high rock column.',
      price: 38000,
      rating: 4.7,
      distance: 21,
      imageUrl:
          'https://www.lemagduvoyageur.com/images/dossiers/2022-08/destination-reve-083947.jpg',
      gallery: [
        'https://images.unsplash.com/photo-1560364897-915e44c8baf7?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3c?auto=format&fit=crop&w=800&q=60',
      ],
    ),
    Destination(
      id: '2',
      name: 'Eiffel Tower',
      location: 'Paris, France',
      description:
          'The iconic Eiffel Tower is one of the most famous landmarks in the world, offering breathtaking views of Paris.',
      price: 120000,
      rating: 4.9,
      distance: 31,
      imageUrl:
          'https://blog.trazler.com/wp-content/uploads/2023/12/Barcelona_Spain-12-800x500.jpeg',
      gallery: [
        'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com-1528909514045-2fa4ac7a08ba?auto=format&fit=crop&w=800&q=60',
      ],
    ),
    Destination(
      id: '3',
      name: 'Grand Canyon',
      location: 'Arizona, USA',
      description:
          'The Grand Canyon is a natural wonder with breathtaking landscapes and hiking opportunities.',
      price: 80000,
      rating: 4.8,
      distance: 41,
      imageUrl:
          'https://www.lemagduvoyageur.com/images/dossiers/2017-03/mini/jersey-103139-310-160.jpg',
      gallery: [
        'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=60',
      ],
    ),
    Destination(
      id: '4',
      name: 'Santorini',
      location: 'Greece',
      description:
          'Santorini is known for its stunning sunsets, whitewashed buildings, and beautiful beaches.',
      price: 95.00,
      rating: 4.6,
      distance: 10,
      imageUrl:
          'https://www.lemagduvoyageur.com/images/dossiers/2025-09/mini/circuit-italie-084245-310-160.jpg',
      gallery: [
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1506702315536-dd8b83e2dcf9?auto=format&fit=crop&w=800&q=60',
      ],
    ),
    Destination(
      id: '5',
      name: 'Machu Picchu',
      location: 'Cusco Region, Peru',
      description:
          'Machu Picchu is an ancient Incan city set high in the Andes Mountains, renowned for its archaeological significance and stunning views.',
      price: 150000,
      rating: 4.9,
      distance: 2,
      imageUrl:
          'https://professionvoyages.com/wp-content/uploads/2016/07/comment-choisir-sa-destination.jpg',
      gallery: [
        'https://images.unsplash.com/photo-1549887534-8e8bb23a77d8?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1549887584-9b1a456ab53b?auto=format&fit=crop&w=800&q=60',
        'https://images.unsplash.com/photo-1549887590-6e8bb23b77d1?auto=format&fit=crop&w=800&q=60',
      ],
    ),
  ];

  List<Destination> get destinations => _destinations;

  Destination getById(String id) =>
      _destinations.firstWhere((dest) => dest.id == id);

  // Ajoutez cette méthode manquante
  Future<void> loadDestinations() async {
    // Simulation d'un chargement asynchrone
    await Future.delayed(const Duration(milliseconds: 500));
    notifyListeners();
  }

  // Méthode optionnelle pour rechercher des destinations
  List<Destination> searchDestinations(String query) {
    if (query.isEmpty) return _destinations;
    
    return _destinations.where((destination) {
      return destination.name.toLowerCase().contains(query.toLowerCase()) ||
             destination.location.toLowerCase().contains(query.toLowerCase()) ||
             destination.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Méthode optionnelle pour filtrer par prix
  List<Destination> filterByPrice(double maxPrice) {
    return _destinations.where((destination) => destination.price <= maxPrice).toList();
  }

  // Méthode optionnelle pour trier par rating
  List<Destination> sortByRating() {
    final sortedList = List<Destination>.from(_destinations);
    sortedList.sort((a, b) => b.rating.compareTo(a.rating));
    return sortedList;
  }
}