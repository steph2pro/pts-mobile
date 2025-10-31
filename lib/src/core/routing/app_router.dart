// app_router.dart
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:ptsmobile/src/features/auth/ui/login_screen.dart';
import 'package:ptsmobile/src/features/auth/ui/register_screen.dart';
import 'package:ptsmobile/src/features/profile/ui/destination_screen.dart';
import 'package:ptsmobile/src/features/home/ui/home_screen.dart';
import 'package:ptsmobile/src/features/notification/ui/notification_detail_screen.dart';
import 'package:ptsmobile/src/features/notification/ui/notifications_list_screen.dart';
import 'package:ptsmobile/src/features/onboarding/ui/onboarding_screen.dart';
import 'package:ptsmobile/src/features/home/ui/home_page_screen.dart';
import 'package:ptsmobile/src/features/splash/ui/splash_screen.dart';
// Import pour les dossiers
import 'package:ptsmobile/src/features/dossiers/ui/dossiers_list_screen.dart';
import 'package:ptsmobile/src/features/dossiers/ui/soumettre_dossier_screen.dart';
import 'package:ptsmobile/src/features/dossiers/ui/dossier_detail_screen.dart';
// Import pour la messagerie
import 'package:ptsmobile/src/features/messagerie/ui/conversations_list_screen.dart';
import 'package:ptsmobile/src/features/messagerie/ui/conversation_detail_screen.dart';
import 'package:ptsmobile/src/features/messagerie/ui/nouvelle_conversation_screen.dart';
// Import pour le profil
import 'package:ptsmobile/src/features/profile/ui/profile_screen.dart';
import 'package:ptsmobile/src/features/profile/ui/service_detail_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page),
        AutoRoute(page: OnboardingRoute.page),
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: RegisterRoute.page),
        AutoRoute(page: HomeRouteRoute.page, initial: true),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: DestinationRoute.page),
        // Routes pour les dossiers
        AutoRoute(page: DossiersListRoute.page),
        AutoRoute(page: SoumettreDossierRoute.page),
        AutoRoute(page: DossierDetailRoute.page),
        // Routes pour la messagerie
        AutoRoute(page: ConversationsListRoute.page),
        AutoRoute(page: ConversationDetailRoute.page),
        AutoRoute(page: NouvelleConversationRoute.page),
        // Routes pour les notifications
        AutoRoute(page: NotificationsListRoute.page),
        AutoRoute(page: NotificationDetailRoute.page),
        // Route pour le profil
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: ServiceDetailRoute.page),
      ];
}