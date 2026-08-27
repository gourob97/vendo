import '../entities/auth_user.dart';

/// Session + auth operations. Sign-in / sign-up / reset land in later Phase 1 slices.
abstract class AuthRepository {
  /// Emits the current user on subscribe, then on every auth change.
  Stream<AuthUser?> watchAuthState();

  /// Sync snapshot — may be stale until the first [watchAuthState] event.
  AuthUser? get currentUser;
}
