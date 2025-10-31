// screens/budget_preferences_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/features/itinerary/logic/itinerary_provider.dart';
import 'package:ptsmobile/src/features/itinerary/models/itinerary_model.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import 'transport_preferences_screen.dart';

class BudgetPreferencesScreen extends StatefulWidget {
  @override
  _BudgetPreferencesScreenState createState() => _BudgetPreferencesScreenState();
}

class _BudgetPreferencesScreenState extends State<BudgetPreferencesScreen> {
  final List<String> _tourBudgetOptions = [
    '\$1000 - \$3000',
    '\$3000 - \$5000', 
    '\$5000 - \$7000',
    '\$7000 - \$9000',
    'Above \$9000'
  ];

  final List<String> _shoppingBudgetOptions = [
    '0 - \$100',
    'Above \$100'
  ];

  String? _selectedTourBudget;
  String? _selectedShoppingBudget;
  TextEditingController _otherInterestController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ItineraryProvider>(context, listen: false);
    final preferences = provider.budgetPreferences;
    
    if (preferences != null) {
      _selectedTourBudget = preferences.tourBudget;
      _selectedShoppingBudget = preferences.shoppingBudget;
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
            
            // Section budget tour
            _buildTourBudgetSection(),
            SizedBox(height: 24),
            
            // Section budget shopping
            _buildShoppingBudgetSection(),
            SizedBox(height: 24),
            
            // Autres intérêts
            _buildOtherInterestsSection(),
            SizedBox(height: 32),
            
            // Bouton suivant
            ElevatedButton(
              onPressed: _selectedTourBudget != null && _selectedShoppingBudget != null
                  ? () {
                      _savePreferences();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TransportPreferencesScreen(),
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

  Widget _buildTourBudgetSection() {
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
              'Your budget for the tour?',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Column(
              children: _tourBudgetOptions.map((budget) {
                return RadioListTile<String>(
                  title: Text(budget),
                  value: budget,
                  groupValue: _selectedTourBudget,
                  onChanged: (value) {
                    setState(() {
                      _selectedTourBudget = value;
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

  Widget _buildShoppingBudgetSection() {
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
              'If you are willing to shop, Your budget',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Column(
              children: _shoppingBudgetOptions.map((budget) {
                return RadioListTile<String>(
                  title: Text(budget),
                  value: budget,
                  groupValue: _selectedShoppingBudget,
                  onChanged: (value) {
                    setState(() {
                      _selectedShoppingBudget = value;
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
    provider.updateBudgetPreferences(
      BudgetPreferences(
        tourBudget: _selectedTourBudget!,
        shoppingBudget: _selectedShoppingBudget!,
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
