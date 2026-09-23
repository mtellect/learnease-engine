import 'package:auto_route/auto_route.dart';
import 'package:learnease_flutter/core/navigation/app_router.dart';

import '../../features/authentication/providers/authentication_provider.dart';
import '../startup/startup_service.dart';

/// Blocks the home shell (and everything under it) unless a user is signed
/// in — on launch that means a freshly stored session restored from the
/// persisted token (see [AuthenticationProvider.restoreSession]).
class AuthenticationGuard extends AutoRouteGuard {
  final AuthenticationProvider _auth;

  AuthenticationGuard([AuthenticationProvider? auth])
    : _auth = auth ?? getIt<AuthenticationProvider>();

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_auth.loggedIn) {
      resolver.next();
    } else {
      resolver.redirectUntil(const LoginRoute());
    }
  }
}
