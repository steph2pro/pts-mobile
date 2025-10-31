// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    ConversationDetailRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<ConversationDetailRouteArgs>(
          orElse: () => ConversationDetailRouteArgs(
              conversationId: pathParams.getString('conversationId')));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ConversationDetailScreen(
          key: args.key,
          conversationId: args.conversationId,
        ),
      );
    },
    ConversationsListRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ConversationsListScreen(),
      );
    },
    DestinationRoute.name: (routeData) {
      final args = routeData.argsAs<DestinationRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: DestinationScreen(
          key: args.key,
          destinationId: args.destinationId,
        ),
      );
    },
    DossierDetailRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<DossierDetailRouteArgs>(
          orElse: () => DossierDetailRouteArgs(
              dossierId: pathParams.getString('dossierId')));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: DossierDetailScreen(
          key: args.key,
          dossierId: args.dossierId,
        ),
      );
    },
    DossiersListRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const DossiersListScreen(),
      );
    },
    HomeRouteRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const HomePageScreen(),
      );
    },
    HomeRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const HomeScreen(),
      );
    },
    LoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const LoginScreen(),
      );
    },
    NotificationDetailRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<NotificationDetailRouteArgs>(
          orElse: () => NotificationDetailRouteArgs(
              notificationId: pathParams.getString('notificationId')));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: NotificationDetailScreen(
          key: args.key,
          notificationId: args.notificationId,
        ),
      );
    },
    NotificationsListRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const NotificationsListScreen(),
      );
    },
    NouvelleConversationRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const NouvelleConversationScreen(),
      );
    },
    OnboardingRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const OnboardingScreen(),
      );
    },
    ProfileRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const ProfileScreen(),
      );
    },
    RegisterRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const RegisterScreen(),
      );
    },
    ServiceDetailRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<ServiceDetailRouteArgs>(
          orElse: () => ServiceDetailRouteArgs(
              serviceId: pathParams.getString('serviceId')));
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ServiceDetailScreen(
          key: args.key,
          serviceId: args.serviceId,
        ),
      );
    },
    SoumettreDossierRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SoumettreDossierScreen(),
      );
    },
    SplashRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const SplashScreen(),
      );
    },
  };
}

/// generated route for
/// [ConversationDetailScreen]
class ConversationDetailRoute
    extends PageRouteInfo<ConversationDetailRouteArgs> {
  ConversationDetailRoute({
    Key? key,
    required String conversationId,
    List<PageRouteInfo>? children,
  }) : super(
          ConversationDetailRoute.name,
          args: ConversationDetailRouteArgs(
            key: key,
            conversationId: conversationId,
          ),
          rawPathParams: {'conversationId': conversationId},
          initialChildren: children,
        );

  static const String name = 'ConversationDetailRoute';

  static const PageInfo<ConversationDetailRouteArgs> page =
      PageInfo<ConversationDetailRouteArgs>(name);
}

class ConversationDetailRouteArgs {
  const ConversationDetailRouteArgs({
    this.key,
    required this.conversationId,
  });

  final Key? key;

  final String conversationId;

  @override
  String toString() {
    return 'ConversationDetailRouteArgs{key: $key, conversationId: $conversationId}';
  }
}

/// generated route for
/// [ConversationsListScreen]
class ConversationsListRoute extends PageRouteInfo<void> {
  const ConversationsListRoute({List<PageRouteInfo>? children})
      : super(
          ConversationsListRoute.name,
          initialChildren: children,
        );

  static const String name = 'ConversationsListRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [DestinationScreen]
class DestinationRoute extends PageRouteInfo<DestinationRouteArgs> {
  DestinationRoute({
    Key? key,
    required String destinationId,
    List<PageRouteInfo>? children,
  }) : super(
          DestinationRoute.name,
          args: DestinationRouteArgs(
            key: key,
            destinationId: destinationId,
          ),
          initialChildren: children,
        );

  static const String name = 'DestinationRoute';

  static const PageInfo<DestinationRouteArgs> page =
      PageInfo<DestinationRouteArgs>(name);
}

class DestinationRouteArgs {
  const DestinationRouteArgs({
    this.key,
    required this.destinationId,
  });

  final Key? key;

  final String destinationId;

  @override
  String toString() {
    return 'DestinationRouteArgs{key: $key, destinationId: $destinationId}';
  }
}

/// generated route for
/// [DossierDetailScreen]
class DossierDetailRoute extends PageRouteInfo<DossierDetailRouteArgs> {
  DossierDetailRoute({
    Key? key,
    required String dossierId,
    List<PageRouteInfo>? children,
  }) : super(
          DossierDetailRoute.name,
          args: DossierDetailRouteArgs(
            key: key,
            dossierId: dossierId,
          ),
          rawPathParams: {'dossierId': dossierId},
          initialChildren: children,
        );

  static const String name = 'DossierDetailRoute';

  static const PageInfo<DossierDetailRouteArgs> page =
      PageInfo<DossierDetailRouteArgs>(name);
}

class DossierDetailRouteArgs {
  const DossierDetailRouteArgs({
    this.key,
    required this.dossierId,
  });

  final Key? key;

  final String dossierId;

  @override
  String toString() {
    return 'DossierDetailRouteArgs{key: $key, dossierId: $dossierId}';
  }
}

/// generated route for
/// [DossiersListScreen]
class DossiersListRoute extends PageRouteInfo<void> {
  const DossiersListRoute({List<PageRouteInfo>? children})
      : super(
          DossiersListRoute.name,
          initialChildren: children,
        );

  static const String name = 'DossiersListRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [HomePageScreen]
class HomeRouteRoute extends PageRouteInfo<void> {
  const HomeRouteRoute({List<PageRouteInfo>? children})
      : super(
          HomeRouteRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRouteRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [NotificationDetailScreen]
class NotificationDetailRoute
    extends PageRouteInfo<NotificationDetailRouteArgs> {
  NotificationDetailRoute({
    Key? key,
    required String notificationId,
    List<PageRouteInfo>? children,
  }) : super(
          NotificationDetailRoute.name,
          args: NotificationDetailRouteArgs(
            key: key,
            notificationId: notificationId,
          ),
          rawPathParams: {'notificationId': notificationId},
          initialChildren: children,
        );

  static const String name = 'NotificationDetailRoute';

  static const PageInfo<NotificationDetailRouteArgs> page =
      PageInfo<NotificationDetailRouteArgs>(name);
}

class NotificationDetailRouteArgs {
  const NotificationDetailRouteArgs({
    this.key,
    required this.notificationId,
  });

  final Key? key;

  final String notificationId;

  @override
  String toString() {
    return 'NotificationDetailRouteArgs{key: $key, notificationId: $notificationId}';
  }
}

/// generated route for
/// [NotificationsListScreen]
class NotificationsListRoute extends PageRouteInfo<void> {
  const NotificationsListRoute({List<PageRouteInfo>? children})
      : super(
          NotificationsListRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationsListRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [NouvelleConversationScreen]
class NouvelleConversationRoute extends PageRouteInfo<void> {
  const NouvelleConversationRoute({List<PageRouteInfo>? children})
      : super(
          NouvelleConversationRoute.name,
          initialChildren: children,
        );

  static const String name = 'NouvelleConversationRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
      : super(
          RegisterRoute.name,
          initialChildren: children,
        );

  static const String name = 'RegisterRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ServiceDetailScreen]
class ServiceDetailRoute extends PageRouteInfo<ServiceDetailRouteArgs> {
  ServiceDetailRoute({
    Key? key,
    required String serviceId,
    List<PageRouteInfo>? children,
  }) : super(
          ServiceDetailRoute.name,
          args: ServiceDetailRouteArgs(
            key: key,
            serviceId: serviceId,
          ),
          rawPathParams: {'serviceId': serviceId},
          initialChildren: children,
        );

  static const String name = 'ServiceDetailRoute';

  static const PageInfo<ServiceDetailRouteArgs> page =
      PageInfo<ServiceDetailRouteArgs>(name);
}

class ServiceDetailRouteArgs {
  const ServiceDetailRouteArgs({
    this.key,
    required this.serviceId,
  });

  final Key? key;

  final String serviceId;

  @override
  String toString() {
    return 'ServiceDetailRouteArgs{key: $key, serviceId: $serviceId}';
  }
}

/// generated route for
/// [SoumettreDossierScreen]
class SoumettreDossierRoute extends PageRouteInfo<void> {
  const SoumettreDossierRoute({List<PageRouteInfo>? children})
      : super(
          SoumettreDossierRoute.name,
          initialChildren: children,
        );

  static const String name = 'SoumettreDossierRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}
