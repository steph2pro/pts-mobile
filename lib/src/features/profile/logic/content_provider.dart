import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class Service {
  final String title;
  final IconData icon;

  Service({required this.title, required this.icon});
}

final List<Service> travelServices = [
  Service(title: 'Hôtels', icon: IconsaxPlusBold.building_4),
  Service(title: 'Vols', icon: IconsaxPlusBold.airplane),
  Service(title: 'Itinéraires', icon: IconsaxPlusBold.map_1),
  Service(title: 'Restaurants', icon: IconsaxPlusBold.reserve),
  Service(title: 'Transport', icon: IconsaxPlusBold.bus),
  Service(title: 'Aventures', icon: IconsaxPlusBold.wallet_remove),
];
