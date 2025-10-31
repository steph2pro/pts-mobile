import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ptsmobile/src/core/routing/app_router.dart';
import 'package:ptsmobile/src/core/theme/app_theme.dart';
import 'package:ptsmobile/src/datasource/auth_api.dart';
import 'package:ptsmobile/src/features/auth/logic/auth_provider.dart';
import 'package:ptsmobile/src/features/profile/logic/destination_provider.dart';
import 'package:ptsmobile/src/features/dossiers/logic/dossier_provider.dart';
import 'package:ptsmobile/src/features/itinerary/logic/itinerary_provider.dart';
import 'package:ptsmobile/src/features/messagerie/logic/messagerie_provider.dart';
import 'package:ptsmobile/src/features/notification/logic/notification_provider.dart';
import 'package:ptsmobile/src/features/profile/logic/profile_provider.dart';

final _appRouter = AppRouter();

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authApi: AuthApi()),
        ),

        ChangeNotifierProvider(create: (_) => DestinationProvider()),
        
        ChangeNotifierProvider(create: (_) => DossierProvider()),
        ChangeNotifierProvider(create: (_) => ItineraryProvider()),
    ChangeNotifierProvider(create: (_) => MessagerieProvider()),
    ChangeNotifierProvider(create: (_) => NotificationProvider()),
    ChangeNotifierProvider(create: (_) => ProfileProvider()),
        // 👉 Tu peux ajouter d'autres providers ici plus tard
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerDelegate: _appRouter.delegate(),
      routeInformationParser: _appRouter.defaultRouteParser(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:ptsmobile/src/core/routing/app_router.dart';
// import 'package:ptsmobile/src/core/theme/app_theme.dart'; // adapte le chemin selon ton projet

// final _appRouter = AppRouter();

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp.router(
//       debugShowCheckedModeBanner: false,
//       routerDelegate: _appRouter.delegate(),
//       routeInformationParser: _appRouter.defaultRouteParser(),
//       theme: AppTheme.lightTheme,
//       darkTheme: AppTheme.darkTheme,
//     );
//   }
// }
