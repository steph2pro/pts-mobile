// features/home/ui/home_page_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/features/home/ui/home_screen.dart';
import 'package:ptsmobile/src/features/dossiers/ui/dossiers_list_screen.dart';
import 'package:ptsmobile/src/features/messagerie/ui/conversations_list_screen.dart';
import 'package:ptsmobile/src/features/notification/logic/notification_provider.dart';
import 'package:ptsmobile/src/features/notification/ui/notifications_list_screen.dart';
import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';
import 'package:provider/provider.dart';

@RoutePage()
class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages =  [
    const HomeScreen(),
    const ConversationsListScreen(), // Messagerie
    const DossiersListScreen(), // Dossiers
    const NotificationsListScreen(), // Notifications & Rappels
  ];

  // Titres pour chaque page
  final List<String> _pageTitles = [
    'Accueil',
    'Messagerie',
    'Mes Dossiers',
    'Alertes',
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  Widget _buildAppBarTitle() {
    return Text(
      _pageTitles[_selectedIndex],
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  List<Widget> _buildAppBarActions() {
    switch (_selectedIndex) {
      case 0: // Accueil
        return [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.search_normal_1),
            onPressed: () {
              // Action de recherche
            },
            tooltip: 'Rechercher',
          ),
          IconButton(
            icon: const Icon(IconsaxPlusBroken.user),
            onPressed: () {
              context.router.push(const ProfileRoute());
            },
            tooltip: 'Mon Profil',
          ),
        ];
      case 1: // Messagerie
        return [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.edit),
            onPressed: () {
              context.router.push(const NouvelleConversationRoute());
            },
            tooltip: 'Nouveau message',
          ),
          IconButton(
            icon: const Icon(IconsaxPlusBroken.user),
            onPressed: () {
              context.router.push(const ProfileRoute());
            },
            tooltip: 'Mon Profil',
          ),
        ];
      case 2: // Dossiers
        return [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.add),
            onPressed: () {
              context.router.push(const SoumettreDossierRoute());
            },
            tooltip: 'Nouveau dossier',
          ),
          IconButton(
            icon: const Icon(IconsaxPlusBroken.user),
            onPressed: () {
              context.router.push(const ProfileRoute());
            },
            tooltip: 'Mon Profil',
          ),
        ];
      case 3: // Alertes
        return [
          Consumer<NotificationProvider>(
            builder: (context, notificationProvider, child) {
              if (notificationProvider.nombreNotificationsNonLues > 0) {
                return Badge(
                  label: Text(notificationProvider.nombreNotificationsNonLues.toString()),
                  child: IconButton(
                    icon: const Icon(IconsaxPlusBroken.tick_circle),
                    onPressed: () {
                      notificationProvider.marquerToutesCommeLues();
                    },
                    tooltip: 'Tout marquer comme lu',
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          IconButton(
            icon: const Icon(IconsaxPlusBroken.user),
            onPressed: () {
              context.router.push(const ProfileRoute());
            },
            tooltip: 'Mon Profil',
          ),
        ];
      default:
        return [
          IconButton(
            icon: const Icon(IconsaxPlusBroken.user),
            onPressed: () {
              context.router.push(const ProfileRoute());
            },
            tooltip: 'Mon Profil',
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: _buildAppBarTitle(),
        actions: _buildAppBarActions(),
        elevation: 0.5,
        backgroundColor: context.colorScheme.surface,
        foregroundColor: context.colorScheme.onSurface,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: context.colorScheme.surface,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: context.colorScheme.primary,
          unselectedItemColor: context.colorScheme.onSurface.withOpacity(0.6),
          selectedFontSize: 12,
          unselectedFontSize: 11,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusBroken.home),
              activeIcon: Icon(IconsaxPlusBold.home),
              label: 'Accueil',
            ),
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusBroken.message),
              activeIcon: Icon(IconsaxPlusBold.message),
              label: 'Messagerie',
            ),
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusBroken.document),
              activeIcon: Icon(IconsaxPlusBold.document_cloud),
              label: 'Dossiers',
            ),
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusBroken.notification),
              activeIcon: Icon(IconsaxPlusBold.notification),
              label: 'Alertes',
            ),
          ],
        ),
      ),
    );
  }
}




// // features/home/ui/home_page_screen.dart
// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'package:iconsax_plus/iconsax_plus.dart';
// import 'package:ptsmobile/src/features/home/ui/home_screen.dart';
// import 'package:ptsmobile/src/features/dossiers/ui/dossiers_list_screen.dart';
// import 'package:ptsmobile/src/features/messagerie/ui/conversations_list_screen.dart';
// import 'package:ptsmobile/src/features/notification/ui/notifications_list_screen.dart';
// import 'package:ptsmobile/src/shared/extensions/context_extensions.dart';

// @RoutePage()
// class HomePageScreen extends StatefulWidget {
//   const HomePageScreen({super.key});

//   @override
//   State<HomePageScreen> createState() => _HomePageScreenState();
// }

// class _HomePageScreenState extends State<HomePageScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages =  [
//     const HomeScreen(),
//     const ConversationsListScreen(), // Messagerie
//     const DossiersListScreen(), // Dossiers
//     const NotificationsListScreen(), // Notifications & Rappels
//   ];

//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           color: context.colorScheme.surface,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 8,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: BottomNavigationBar(
//           currentIndex: _selectedIndex,
//           onTap: _onItemTapped,
//           backgroundColor: context.colorScheme.surface,
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: context.colorScheme.primary,
//           unselectedItemColor: context.colorScheme.onSurface.withOpacity(0.6),
//           selectedFontSize: 12,
//           unselectedFontSize: 11,
//           elevation: 0,
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(IconsaxPlusBroken.home),
//               activeIcon: Icon(IconsaxPlusBold.home),
//               label: 'Accueil',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(IconsaxPlusBroken.message),
//               activeIcon: Icon(IconsaxPlusBold.message),
//               label: 'Messagerie',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(IconsaxPlusBroken.document),
//               activeIcon: Icon(IconsaxPlusBold.document_cloud),
//               label: 'Dossiers',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(IconsaxPlusBroken.notification),
//               activeIcon: Icon(IconsaxPlusBold.notification),
//               label: 'Alertes',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }