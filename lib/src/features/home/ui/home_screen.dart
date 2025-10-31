// features/home/ui/home_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/core/theme/app_size.dart';
import 'package:ptsmobile/src/features/profile/logic/profile_provider.dart';
import 'package:ptsmobile/src/features/profile/logic/destination_provider.dart';
import 'package:ptsmobile/src/features/notification/logic/notification_provider.dart';
import 'package:ptsmobile/src/features/profile/models/content_models.dart';
import 'package:ptsmobile/src/shared/components/forms/input.dart';
import 'package:ptsmobile/src/shared/components/home_components/destination_item.dart';
import 'package:ptsmobile/src/shared/components/home_components/services.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Charger les notifications et les services au démarrage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationProvider>().chargerNotifications();
      context.read<ProfileProvider>().chargerProfil();
      context.read<DestinationProvider>().loadDestinations();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
        backgroundColor: context.colorScheme.inversePrimary,
      ),
      backgroundColor: context.colorScheme.onPrimary,
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header avec recherche et notifications
            _buildHeaderSection(context),
            
            // Section Services Digitaux
            _buildServicesSection(context),

            // Section Services de Voyage et Immigration
            _buildVoyageImmigrationSection(context),
         
            // Section Destinations (conservée)
            _buildDestinationsSection(context),

            // Section Domaines d'Expertise
            _buildDomainesExpertiseSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, _) {
        final user = profileProvider.currentUser;
        
        return Container(
          padding: const EdgeInsets.all(23),
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: context.colorScheme.inversePrimary,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Barre supérieure avec salutation et notifications
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user != null 
                          ? 'Salut! ${user.prenom}'
                          : 'Salut! Cher client',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Découvrez nos services digitaux et d\'immigration',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onPrimary.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                  
                  // Badge de notifications avec compteur
                  Consumer<NotificationProvider>(
                    builder: (context, notificationProvider, _) {
                      final nombreNonLues = notificationProvider.nombreNotificationsNonLues;
                      
                      return Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: context.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Bouton de notification
                            IconButton(
                              icon: Icon(
                                Icons.notifications,
                                color: context.colorScheme.onPrimary,
                                size: 22,
                              ),
                              onPressed: () {
                                context.router.push(const NotificationsListRoute());
                              },
                            ),
                            
                            // Badge avec compteur
                            if (nombreNonLues > 0)
                              Positioned(
                                top: 6,
                                right: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: context.colorScheme.primaryContainer,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.3),
                                        blurRadius: 4,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 18,
                                    minHeight: 18,
                                  ),
                                  child: Text(
                                    nombreNonLues > 9 ? '9+' : nombreNonLues.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      height: 1.0,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Barre de recherche avec bouton de synchronisation
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Input(
                        controller: _searchController,
                        prefixIcon: Icon(
                          Icons.search,
                          color: context.colorScheme.primary,
                        ),
                        hintText: 'Rechercher ...',
                        onChanged: (value) {
                          // Implémentation de la recherche
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Bouton de synchronisation
                    Container(
                      margin: const EdgeInsets.only(bottom: 40),
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          IconsaxPlusBroken.refresh,
                          color: context.colorScheme.primary,
                          size: 24,
                        ),
                        onPressed: () {
                          _onSyncPressed(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, _) {
        final servicesDigitaux = profileProvider.services.where((service) => 
          _isServiceDigital(service.titre)
        ).toList();

        final servicesPopulaires = servicesDigitaux.length > 4 
            ? servicesDigitaux.sublist(0, 4) 
            : servicesDigitaux;

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nos Services Digitaux',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _onVoirPlusServicesPressed(context, 'digitaux');
                    }, 
                    child: Text(
                      'Voir plus',
                      style: context.textTheme.bodySmall!.copyWith(
                        fontSize: 14, 
                        color: context.colorScheme.surfaceTint,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Liste horizontale des services digitaux populaires
              SizedBox(
                height: 120,
                child: servicesPopulaires.isEmpty
                    ? _buildEmptyServicesState('digitaux')
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        itemCount: servicesPopulaires.length,
                        itemBuilder: (context, index) {
                          final service = servicesPopulaires[index];

                          // Couleurs pour services digitaux
                          final bgColor = index % 3 == 0
                              ? context.colorScheme.primaryContainer
                              : index % 3 == 1
                                  ? context.colorScheme.secondaryContainer
                                  : context.colorScheme.tertiaryContainer;

                          final iconColor = index % 3 == 0
                              ? context.colorScheme.primary
                              : index % 3 == 1
                                  ? context.colorScheme.secondary
                                  : context.colorScheme.tertiary;

                          return Services(
                            title: service.titre,
                            iconData: _getServiceIcon(service.icone),
                            bgColor: bgColor,
                            iconColor: iconColor,
                            onTap: () {
                              _onServicePressed(service);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVoyageImmigrationSection(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, _) {
        final servicesVoyage = profileProvider.services.where((service) => 
          _isServiceVoyageImmigration(service.titre)
        ).toList();

        final servicesPopulairesVoyage = servicesVoyage.length > 4 
            ? servicesVoyage.sublist(0, 4) 
            : servicesVoyage;

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Voyage & Immigration',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _onVoirPlusServicesPressed(context, 'voyage');
                    }, 
                    child: Text(
                      'Voir plus',
                      style: context.textTheme.bodySmall!.copyWith(
                        fontSize: 14, 
                        color: context.colorScheme.surfaceTint,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Liste horizontale des services voyage/immigration
              SizedBox(
                height: 120,
                child: servicesPopulairesVoyage.isEmpty
                    ? _buildEmptyServicesState('voyage')
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        itemCount: servicesPopulairesVoyage.length,
                        itemBuilder: (context, index) {
                          final service = servicesPopulairesVoyage[index];

                          // Couleurs spécifiques pour voyage/immigration
                          final bgColor = index % 3 == 0
                              ? Color(0xFFE3F2FD) // Bleu clair
                              : index % 3 == 1
                                  ? Color(0xFFE8F5E8) // Vert clair
                                  : Color(0xFFF3E5F5); // Violet clair

                          final iconColor = index % 3 == 0
                              ? Color(0xFF1976D2) // Bleu
                              : index % 3 == 1
                                  ? Color(0xFF388E3C) // Vert
                                  : Color(0xFF7B1FA2); // Violet

                          return Services(
                            title: service.titre,
                            iconData: _getServiceIcon(service.icone),
                            bgColor: bgColor,
                            iconColor: iconColor,
                            onTap: () {
                              _onServicePressed(service);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDestinationsSection(BuildContext context) {
    return Consumer<DestinationProvider>(
      builder: (context, destinationProvider, _) {
        final destinations = destinationProvider.destinations;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Destinations populaires',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _onVoirPlusDestinationsPressed(context);
                    }, 
                    child: Text(
                      'Voir plus',
                      style: context.textTheme.bodySmall!.copyWith(
                        fontSize: 14, 
                        color: context.colorScheme.surfaceTint,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
                    
              destinations.isEmpty
                  ? _buildEmptyDestinationsState()
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: destinations.length,
                      itemBuilder: (context, index) {
                        final dest = destinations[index];

                        return DestinationItem(
                          destination: dest,
                          onTap: () {
                            _onDestinationPressed(dest.name);
                          },
                        );
                      },
                    ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDomainesExpertiseSection(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileProvider, _) {
        final services = profileProvider.services;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tous nos Services',
                    style: context.textTheme.titleLarge!.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _onVoirPlusDomainesPressed(context);
                    }, 
                    child: Text(
                      'Voir plus',
                      style: context.textTheme.bodySmall!.copyWith(
                        fontSize: 14, 
                        color: context.colorScheme.surfaceTint,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
                      
              services.isEmpty
                  ? _buildEmptyServicesState('tous')
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        final service = services[index];
                        final isDigital = _isServiceDigital(service.titre);
                        final isVoyage = _isServiceVoyageImmigration(service.titre);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isDigital 
                                  ? context.colorScheme.primary.withOpacity(0.1)
                                  : isVoyage
                                    ? Color(0xFF1976D2).withOpacity(0.1)
                                    : context.colorScheme.secondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                service.icone,
                                style: const TextStyle(fontSize: 20),
                              ),
                            ),
                            title: Text(
                              service.titre,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              service.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                            trailing: Chip(
                              label: Text(
                                isDigital ? 'Digital' : 'Immigration',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                              ),
                              backgroundColor: isDigital 
                                ? context.colorScheme.primary
                                : Color(0xFF1976D2),
                            ),
                            onTap: () {
                              _onServicePressed(service);
                            },
                          ),
                        );
                      },
                    ),
            ],
          ),
        );
      },
    );
  }

  // États vides
  Widget _buildEmptyServicesState(String type) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(
            type == 'voyage' ? IconsaxPlusBroken.airplane : IconsaxPlusBroken.code,
            size: 50,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            type == 'voyage' 
              ? 'Aucun service de voyage disponible'
              : 'Aucun service digital disponible',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Les services seront bientôt disponibles',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyDestinationsState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(
            IconsaxPlusBroken.location,
            size: 50,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'Aucune destination disponible',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Méthodes de gestion des actions
  void _onSyncPressed(BuildContext context) {
    // Recharger les données
    context.read<NotificationProvider>().chargerNotifications();
    context.read<ProfileProvider>().chargerProfil();
    context.read<DestinationProvider>().loadDestinations();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Données synchronisées'),
        backgroundColor: context.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _onVoirPlusServicesPressed(BuildContext context, String type) {
    // Navigation vers la page profil avec filtre par type
    context.router.push(const ProfileRoute());
  }

  void _onVoirPlusDestinationsPressed(BuildContext context) {
    // Navigation vers la page des destinations
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Affichage de toutes les destinations')),
    );
  }

  void _onVoirPlusDomainesPressed(BuildContext context) {
    // Navigation vers la page complète des services
    context.router.push(const ProfileRoute());
  }

  void _onServicePressed(Service service) {
    // Navigation vers les détails du service
    context.router.push(ServiceDetailRoute(serviceId: service.id));
  }

  void _onDestinationPressed(String destinationName) {
    // Navigation vers les détails de la destination
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Destination $destinationName sélectionnée')),
    );
  }

  // Helper pour identifier les services digitaux
  bool _isServiceDigital(String titre) {
    final digitalKeywords = [
      'développement', 'web', 'mobile', 'maintenance', 'cybersécurité',
      'réseaux', 'infogérance', 'seo', 'sea', 'gestion numérique', 'digital'
    ];
    return digitalKeywords.any((keyword) => titre.toLowerCase().contains(keyword));
  }

  // Helper pour identifier les services voyage/immigration
  bool _isServiceVoyageImmigration(String titre) {
    final voyageKeywords = [
      'immigration', 'visa', 'voyage', 'étude', 'travail', 'résidence',
      'citoyenneté', 'évaluation', 'dossier', 'consultation', 'entretien'
    ];
    return voyageKeywords.any((keyword) => titre.toLowerCase().contains(keyword));
  }

  // Helper pour convertir les icônes emoji en IconData
  IconData _getServiceIcon(String emoji) {
    switch (emoji) {
      case '🌐':
        return IconsaxPlusBroken.global;
      case '📱':
        return IconsaxPlusBroken.mobile;
      case '🔧':
        return IconsaxPlusBroken.cpu_setting;
      case '🛡️':
        return IconsaxPlusBroken.security_safe;
      case '📡':
        return IconsaxPlusBroken.wifi_square;
      case '🚀':
        return IconsaxPlusBroken.filter_square;
      case '📈':
        return IconsaxPlusBroken.chart_2;
      case '💼':
        return IconsaxPlusBroken.briefcase;
      case '✈️':
        return IconsaxPlusBroken.airplane;
      case '📋':
        return IconsaxPlusBroken.document_text;
      case '🎓':
        return IconsaxPlusBroken.teacher;
      case '💼':
        return IconsaxPlusBroken.briefcase;
      case '🏠':
        return IconsaxPlusBroken.house;
      case '🛂':
        return IconsaxPlusBroken.security_user;
      default:
        return IconsaxPlusBroken.code;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}










// // features/home/ui/home_screen.dart
// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'package:iconsax_plus/iconsax_plus.dart';
// import 'package:provider/provider.dart';
// import 'package:ptsmobile/src/core/routing/app_router.dart';
// import 'package:ptsmobile/src/core/theme/app_size.dart';
// import 'package:ptsmobile/src/features/profile/logic/content_provider.dart';
// import 'package:ptsmobile/src/features/profile/logic/destination_provider.dart';
// import 'package:ptsmobile/src/features/notification/logic/notification_provider.dart';
// import 'package:ptsmobile/src/shared/components/forms/input.dart';
// import 'package:ptsmobile/src/shared/components/home_components/destination_item.dart';
// import 'package:ptsmobile/src/shared/components/home_components/services.dart';
// import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

// @RoutePage()
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final TextEditingController _searchController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     // Charger les notifications au démarrage
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<NotificationProvider>().chargerNotifications();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         toolbarHeight: 0,
//         backgroundColor: context.colorScheme.inversePrimary,
//       ),
//       backgroundColor: context.colorScheme.onPrimary,
      
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Header avec recherche et notifications
//             _buildHeaderSection(context),
            
//             // Section Services
//             _buildServicesSection(context),
         
//             // Section Destinations
//             _buildDestinationsSection(context),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeaderSection(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(23),
//       width: double.infinity,
//       height: 200,
//       decoration: BoxDecoration(
//         color: context.colorScheme.inversePrimary,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(20),
//           bottomRight: Radius.circular(20),
//         ),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Barre supérieure avec salutation et notifications
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Salut! cher visiteur',
//                     style: context.textTheme.bodyLarge?.copyWith(
//                       color: context.colorScheme.onPrimary,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'Let\'s start your journey',
//                     style: context.textTheme.bodySmall?.copyWith(
//                       color: context.colorScheme.onPrimary.withOpacity(0.8),
//                     ),
//                   ),
//                 ],
//               ),
              
//               // Badge de notifications avec compteur
//               Consumer<NotificationProvider>(
//                 builder: (context, notificationProvider, _) {
//                   final nombreNonLues = notificationProvider.nombreNotificationsNonLues;
                  
//                   return Container(
//                     width: 45,
//                     height: 45,
//                     decoration: BoxDecoration(
//                       color: context.colorScheme.primaryContainer,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 4,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Stack(
//                       clipBehavior: Clip.none,
//                       children: [
//                         // Bouton de notification
//                         IconButton(
//                           icon: Icon(
//                             Icons.notifications,
//                             color: context.colorScheme.onPrimary,
//                             size: 22,
//                           ),
//                           onPressed: () {
//                             context.router.push(const NotificationsListRoute());
//                           },
//                         ),
                        
//                         // Badge avec compteur
//                         if (nombreNonLues > 0)
//                           Positioned(
//                             top: 6,
//                             right: 6,
//                             child: Container(
//                               padding: const EdgeInsets.all(4),
//                               decoration: BoxDecoration(
//                                 color: Colors.red,
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: context.colorScheme.primaryContainer,
//                                   width: 2,
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.red.withOpacity(0.3),
//                                     blurRadius: 4,
//                                     spreadRadius: 1,
//                                   ),
//                                 ],
//                               ),
//                               constraints: const BoxConstraints(
//                                 minWidth: 18,
//                                 minHeight: 18,
//                               ),
//                               child: Text(
//                                 nombreNonLues > 9 ? '9+' : nombreNonLues.toString(),
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 9,
//                                   fontWeight: FontWeight.bold,
//                                   height: 1.0,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
          
//           const SizedBox(height: 24),
          
//           // Barre de recherche avec bouton de synchronisation
//           Expanded(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Expanded(
//                   child: Input(
//                     controller: _searchController,
//                     prefixIcon: Icon(
//                       Icons.search,
//                       color: context.colorScheme.primary,
//                     ),
//                     hintText: 'Rechercher une destination...',
//                     onChanged: (value) {
//                       // Implémentation de la recherche
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 // Bouton de synchronisation
//                 Container(
//                   margin: const EdgeInsets.only(bottom: 40),
//                   width: 52,
//                   height: 52,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 6,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: IconButton(
//                     icon: Icon(
//                       IconsaxPlusBroken.bookmark,
//                       color: context.colorScheme.primary,
//                       size: 24,
//                     ),
//                     onPressed: () {
//                       _onSyncPressed(context);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildServicesSection(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Nos Services',
//                 style: context.textTheme.titleLarge!.copyWith(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               InkWell(
//                 onTap: () {
//                   _onVoirPlusServicesPressed();
//                 }, 
//                 child: Text(
//                   'Voir plus',
//                   style: context.textTheme.bodySmall!.copyWith(
//                     fontSize: 14, 
//                     color: context.colorScheme.surfaceTint,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
          
//           // Liste horizontale des services
//           SizedBox(
//             height: 110,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 4),
//               itemCount: travelServices.length,
//               itemBuilder: (context, index) {
//                 final service = travelServices[index];

//                 // Couleurs alternées pour un design dynamique
//                 final bgColor = index % 3 == 0
//                     ? context.colorScheme.primaryContainer
//                     : index % 3 == 1
//                         ? context.colorScheme.secondaryContainer
//                         : context.colorScheme.tertiaryContainer;

//                 final iconColor = index % 3 == 0
//                     ? context.colorScheme.primary
//                     : index % 3 == 1
//                         ? context.colorScheme.secondary
//                         : context.colorScheme.tertiary;

//                 return Services(
//                   title: service.title,
//                   iconData: service.icon,
//                   bgColor: bgColor,
//                   iconColor: iconColor,
//                   // onTap: () {
//                   //   _onServicePressed(service.title);
//                   // },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDestinationsSection(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Destinations populaires',
//                 style: context.textTheme.titleLarge!.copyWith(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               InkWell(
//                 onTap: () {
//                   _onVoirPlusDestinationsPressed();
//                 }, 
//                 child: Text(
//                   'Voir plus',
//                   style: context.textTheme.bodySmall!.copyWith(
//                     fontSize: 14, 
//                     color: context.colorScheme.surfaceTint,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
                
//           Consumer<DestinationProvider>(
//             builder: (context, destinationProvider, _) {
//               final destinations = destinationProvider.destinations;

//               return ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 itemCount: destinations.length,
//                 itemBuilder: (context, index) {
//                   final dest = destinations[index];

//                   return DestinationItem(
//                     destination: dest,
//                     onTap: () {
//                       _onDestinationPressed(dest.name);
//                     },
//                   );
//                 },
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // Méthodes de gestion des actions
//   void _onSyncPressed(BuildContext context) {
//     // Recharger les données
//     context.read<NotificationProvider>().chargerNotifications();
//     context.read<DestinationProvider>().loadDestinations();
    
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: const Text('Données synchronisées'),
//         backgroundColor: context.colorScheme.primary,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//     );
//   }

//   void _onVoirPlusServicesPressed() {
//     // Navigation vers la page complète des services
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Affichage de tous les services')),
//     );
//   }

//   void _onVoirPlusDestinationsPressed() {
//     // Navigation vers la page complète des destinations
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Affichage de toutes les destinations')),
//     );
//   }

//   void _onServicePressed(String serviceName) {
//     // Action spécifique selon le service
//     switch (serviceName) {
//       case 'Vols':
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Recherche de $serviceName...')),
//         );
//         break;
//       case 'Hôtels':
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Recherche d\'$serviceName...')),
//         );
//         break;
//       case 'Visites':
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Planification de $serviceName...')),
//         );
//         break;
//       case 'Assurance':
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Souscription $serviceName...')),
//         );
//         break;
//       default:
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Service $serviceName sélectionné')),
//         );
//     }
//   }

//   void _onDestinationPressed(String destinationName) {
//     // Navigation vers les détails de la destination
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Destination $destinationName sélectionnée')),
//     );
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }
// }






