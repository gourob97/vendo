import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

/// Route-scoped Profile loader (9.1 header from Firestore).
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.profileRepository, required this.authRepository})
    : super(const ProfileState.loading());

  final ProfileRepository profileRepository;
  final AuthRepository authRepository;

  Future<void> load() async {
    final previousLoaded = switch (state) {
      final ProfileLoaded loaded => loaded,
      _ => null,
    };
    if (previousLoaded != null) {
      emit(previousLoaded.copyWith(loadFailure: null));
    } else {
      emit(const ProfileState.loading());
    }

    final result = await profileRepository.getProfile();
    if (isClosed) return;

    result.when(
      success: (profile) => emit(ProfileState.loaded(profile)),
      failure: (failure) {
        final fallback = _fromAuth(authRepository.currentUser);
        final banner = failure is NotFoundFailure ? null : failure;

        if (fallback != null) {
          emit(ProfileState.loaded(fallback, loadFailure: banner));
          return;
        }
        if (previousLoaded != null) {
          emit(previousLoaded.copyWith(loadFailure: failure));
          return;
        }
        emit(ProfileState.error(failure));
      },
    );
  }

  UserProfile? _fromAuth(AuthUser? user) {
    if (user == null) return null;
    return UserProfile(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName ?? '',
    );
  }
}
