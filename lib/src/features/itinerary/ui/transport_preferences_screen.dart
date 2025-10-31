// screens/transport_preferences_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/itinerary/logic/itinerary_provider.dart';
import 'package:ptsmobile/src/features/itinerary/models/itinerary_model.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

class TransportPreferencesScreen extends StatefulWidget {
  @override
  _TransportPreferencesScreenState createState() => _TransportPreferencesScreenState();
}

class _TransportPreferencesScreenState extends State<TransportPreferencesScreen> {
  final List<String> _availableTransportModes = [
    'Car/Rental',
    'Taxi/Cab',
    'Train',
    'Bus',
    'Bicycle'
  ];

  final List<String> _rentalOptions = [
    'With driver',
    'Without driver'
  ];

  List<String> _selectedTransportModes = [];
  String? _selectedRentalOption;
  TextEditingController _otherInterestController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ItineraryProvider>(context, listen: false);
    final preferences = provider.transportPreferences;
    
    if (preferences != null) {
      _selectedTransportModes = List.from(preferences.transportModes);
      _selectedRentalOption = preferences.rentalPreference;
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
            
            // Section modes de transport
            _buildTransportModesSection(),
            SizedBox(height: 24),
            
            // Section location de voiture
            _buildRentalSection(),
            SizedBox(height: 24),
            
            // Autres intérêts
            _buildOtherInterestsSection(),
            SizedBox(height: 32),
            
            // Bouton Terminer
            ElevatedButton(
              onPressed: _selectedTransportModes.isNotEmpty && _selectedRentalOption != null
                  ? () {
                      _savePreferences();
                      _generateFinalItinerary(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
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

  Widget _buildTransportModesSection() {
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
              'How do you prefer to travel during your trip?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'And we expect this point.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableTransportModes.map((mode) {
                return FilterChip(
                  label: Text(mode),
                  selected: _selectedTransportModes.contains(mode),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedTransportModes.add(mode);
                      } else {
                        _selectedTransportModes.remove(mode);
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

  Widget _buildRentalSection() {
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
              'Are you wish to rent a car?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Column(
              children: _rentalOptions.map((option) {
                return RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: _selectedRentalOption,
                  onChanged: (value) {
                    setState(() {
                      _selectedRentalOption = value;
                    });
                  },
                  contentPadding: EdgeInsets.zero,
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
    provider.updateTransportPreferences(
      TransportPreferences(
        transportModes: _selectedTransportModes,
        rentalPreference: _selectedRentalOption!,
        otherInterest: _otherInterestController.text.isEmpty 
            ? null 
            : _otherInterestController.text,
      ),
    );
  }

  void _generateFinalItinerary(BuildContext context) {
    final provider = Provider.of<ItineraryProvider>(context, listen: false);
    final completePreferences = provider.getCompletePreferences();
    
    // Simulation de génération d'itinéraire complet
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Itinerary Generated Successfully!'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Your complete travel itinerary has been created with AI.'),
              SizedBox(height: 16),
              Text('📅 Travel Dates: ${completePreferences.basicInfo.travelDate}'),
              Text('👥 Travelers: ${completePreferences.basicInfo.adults} Adults, ${completePreferences.basicInfo.children} Children'),
              Text('🏨 Hotel: ${completePreferences.hotelPreferences.hotelTypes.join(', ')}'),
              Text('💰 Budget: ${completePreferences.budgetPreferences.tourBudget}'),
              Text('🚗 Transport: ${completePreferences.transportPreferences.transportModes.join(', ')}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: Text('View Itinerary'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _otherInterestController.dispose();
    super.dispose();
  }
}