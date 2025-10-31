// screens/hotel_preferences_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/itinerary/logic/itinerary_provider.dart';
import 'package:ptsmobile/src/features/itinerary/models/itinerary_model.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import 'budget_preferences_screen.dart';

class HotelPreferencesScreen extends StatefulWidget {
  @override
  _HotelPreferencesScreenState createState() => _HotelPreferencesScreenState();
}

class _HotelPreferencesScreenState extends State<HotelPreferencesScreen> {
  final List<String> _availableRatings = [
    '1 star',
    '3 star', 
    '5 star',
    '7 star',
    'Other'
  ];

  final List<String> _availableHotelTypes = [
    'Luxury',
    'Boutique',
    'Casual',
    'Resort',
    'Other'
  ];

  List<String> _selectedRatings = [];
  List<String> _selectedHotelTypes = [];
  TextEditingController _otherInterestController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ItineraryProvider>(context, listen: false);
    final preferences = provider.hotelPreferences;
    
    if (preferences != null) {
      _selectedRatings = List.from(preferences.ratings);
      _selectedHotelTypes = List.from(preferences.hotelTypes);
      _otherInterestController.text = preferences.otherInterest ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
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
            
            // Section notation hôtel
            _buildHotelRatingSection(),
            SizedBox(height: 24),
            
            // Section type d'hôtel
            _buildHotelTypeSection(),
            SizedBox(height: 24),
            
            // Autres intérêts
            _buildOtherInterestsSection(),
            SizedBox(height: 32),
            
            // Bouton suivant
            ElevatedButton(
              onPressed: _selectedRatings.isNotEmpty && _selectedHotelTypes.isNotEmpty 
                  ? () {
                      _savePreferences();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BudgetPreferencesScreen(),
                        ),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Next'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelRatingSection() {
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
              'What hotel rating are you seeking?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'About online ratings',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableRatings.map((rating) {
                return FilterChip(
                  label: Text(rating),
                  selected: _selectedRatings.contains(rating),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedRatings.add(rating);
                      } else {
                        _selectedRatings.remove(rating);
                      }
                    });
                  },
                  backgroundColor: Colors.grey[100],
                  selectedColor: Colors.blue[100],
                  checkmarkColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelTypeSection() {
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
              'Preferred hotel type',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableHotelTypes.map((type) {
                return FilterChip(
                  label: Text(type),
                  selected: _selectedHotelTypes.contains(type),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedHotelTypes.add(type);
                      } else {
                        _selectedHotelTypes.remove(type);
                      }
                    });
                  },
                  backgroundColor: Colors.grey[100],
                  selectedColor: Colors.blue[100],
                  checkmarkColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtherInterestsSection() {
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
              'Add other interests 😊',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _otherInterestController,
              decoration: InputDecoration(
                hintText: 'Other interests...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  void _savePreferences() {
    final provider = Provider.of<ItineraryProvider>(context, listen: false);
    provider.updateHotelPreferences(
      HotelPreferences(
        ratings: _selectedRatings,
        hotelTypes: _selectedHotelTypes,
        otherInterest: _otherInterestController.text.isEmpty 
            ? null 
            : _otherInterestController.text,
      ),
    );
  }

  @override
  void dispose() {
    _otherInterestController.dispose();
    super.dispose();
  }
}