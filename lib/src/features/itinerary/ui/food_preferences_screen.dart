// screens/food_preferences_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/itinerary/logic/itinerary_provider.dart';
import 'package:ptsmobile/src/features/itinerary/models/itinerary_model.dart';
import 'package:ptsmobile/src/features/itinerary/ui/hotel_preferences_screen.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

class FoodPreferencesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ItineraryProvider>(context);
    final preferences = provider.foodPreferences!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Itinerary Generator',
           style: context.textTheme.titleLarge!.copyWith(
             fontSize: 22,
             color: context.colorScheme.primary,
           ),),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '9.41',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Itinerary Generator',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 24),
            
            // Section préférences alimentaires
            _buildFoodPreferencesSection(preferences),
            SizedBox(height: 24),
            
            // Bouton de génération
            ElevatedButton(
              onPressed: () {
                // Générer l'itinéraire
                _generateItinerary(context); 
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HotelPreferencesScreen(), // Changé ici
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Generate Itinerary'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodPreferencesSection(FoodPreferences preferences) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What type of food do you enjoy?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            
            // Préférences diététiques
            _buildSectionTitle('Diet Preferences'),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: preferences.dietPreferences
                  .map((pref) => _buildChip(pref))
                  .toList(),
            ),
            SizedBox(height: 16),
            
            // Types de cuisine
            _buildSectionTitle('Cuisine Types'),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: preferences.cuisineTypes
                  .map((cuisine) => _buildChip(cuisine))
                  .toList(),
            ),
            SizedBox(height: 16),
            
            // Intérêts spéciaux
            _buildSectionTitle('Special Interests'),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: preferences.specialInterests
                  .map((interest) => _buildChip(interest))
                  .toList(),
            ),
            SizedBox(height: 16),
            
            // Ajouter d'autres intérêts
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.blue,
                side: BorderSide(color: Colors.blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Add other interests'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.grey[700],
      ),
    );
  }

  Widget _buildChip(String label) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.grey[100],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  void _generateItinerary(BuildContext context) {
    // Simulation de génération d'itinéraire
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Itinerary Generated'),
        content: Text('Your AI-powered itinerary has been created successfully!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}