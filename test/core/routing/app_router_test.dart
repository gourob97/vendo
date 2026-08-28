import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/core/routing/app_routes.dart';
import 'package:vendo/core/routing/auth_redirect.dart';
import 'package:vendo/features/auth/domain/entities/auth_user.dart';
import 'package:vendo/features/auth/presentation/bloc/auth_bloc.dart';

void main() {
  const user = AuthUser(uid: 'u1', email: 'ada@example.com');

  test('unknown keeps the current location', () {
    expect(
      resolveAuthRedirect(
        authState: const AuthState.unknown(),
        matchedLocation: AppRoutes.orders,
        fromQuery: null,
      ),
      isNull,
    );
  });

  test('unauthenticated /orders redirects to login with from', () {
    expect(
      resolveAuthRedirect(
        authState: const AuthState.unauthenticated(),
        matchedLocation: AppRoutes.orders,
        fromQuery: null,
      ),
      '/login?from=%2Forders',
    );
  });

  test('authenticated /login?from=/orders restores orders', () {
    expect(
      resolveAuthRedirect(
        authState: const AuthState.authenticated(user),
        matchedLocation: AppRoutes.login,
        fromQuery: AppRoutes.orders,
      ),
      AppRoutes.orders,
    );
  });

  test('authenticated /login?from=https://evil goes home', () {
    expect(
      resolveAuthRedirect(
        authState: const AuthState.authenticated(user),
        matchedLocation: AppRoutes.login,
        fromQuery: 'https://evil.example',
      ),
      AppRoutes.home,
    );
  });
}
