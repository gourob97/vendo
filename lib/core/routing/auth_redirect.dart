import 'package:vendo/core/routing/app_routes.dart';
import 'package:vendo/features/auth/presentation/bloc/auth_bloc.dart';

/// Pure auth-guard decision — used by GoRouter and unit tests.
String? resolveAuthRedirect({
  required AuthState authState,
  required String matchedLocation,
  required String? fromQuery,
}) {
  final isSplash = matchedLocation == AppRoutes.splash;
  final isPublicAuth = AppRoutes.publicAuthPaths.contains(matchedLocation);

  return authState.when(
    unknown: () => null,
    unauthenticated: () {
      if (isPublicAuth) return null;
      return AppRoutes.loginWithReturn(
        isSplash ? fromQuery : matchedLocation,
      );
    },
    authenticated: (_, _) {
      if (isSplash || isPublicAuth) {
        return AppRoutes.safeReturnPath(fromQuery) ?? AppRoutes.home;
      }
      return null;
    },
  );
}
