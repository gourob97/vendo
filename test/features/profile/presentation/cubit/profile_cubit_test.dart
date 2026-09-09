import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/auth/domain/entities/auth_user.dart';
import 'package:vendo/features/profile/domain/entities/user_profile.dart';
import 'package:vendo/features/profile/presentation/cubit/profile_cubit.dart';

import '../../../../helpers/mocks.dart';

void main() {
  late MockProfileRepository profileRepo;
  late MockAuthRepository authRepo;
  late ProfileCubit cubit;

  const firestoreProfile = UserProfile(
    uid: 'u1',
    email: 'ada@example.com',
    displayName: 'Ada Lovelace',
  );

  const authUser = AuthUser(
    uid: 'u1',
    email: 'ada@example.com',
    displayName: 'Ada',
  );

  const authProfile = UserProfile(
    uid: 'u1',
    email: 'ada@example.com',
    displayName: 'Ada',
  );

  setUp(() {
    profileRepo = MockProfileRepository();
    authRepo = MockAuthRepository();
    cubit = ProfileCubit(
      profileRepository: profileRepo,
      authRepository: authRepo,
    );
  });

  tearDown(() => cubit.close());

  test('starts in loading', () {
    expect(cubit.state, const ProfileState.loading());
  });

  test('load emits loaded from Firestore', () async {
    when(
      () => profileRepo.getProfile(),
    ).thenAnswer((_) async => const Result.success(firestoreProfile));

    await cubit.load();

    expect(cubit.state, const ProfileState.loaded(firestoreProfile));
    verifyNever(() => authRepo.currentUser);
  });

  test('load falls back to AuthUser when the profile doc is missing', () async {
    when(() => profileRepo.getProfile()).thenAnswer(
      (_) async => const Result.failure(Failure.notFound('Profile not found')),
    );
    when(() => authRepo.currentUser).thenReturn(authUser);

    await cubit.load();

    expect(cubit.state, const ProfileState.loaded(authProfile));
  });

  test('load emits error when notFound and there is no AuthUser', () async {
    when(() => profileRepo.getProfile()).thenAnswer(
      (_) async => const Result.failure(Failure.notFound('Profile not found')),
    );
    when(() => authRepo.currentUser).thenReturn(null);

    await cubit.load();

    expect(
      cubit.state,
      const ProfileState.error(Failure.notFound('Profile not found')),
    );
  });

  test(
    'load falls back to AuthUser on network failure and keeps loadFailure',
    () async {
      when(() => profileRepo.getProfile()).thenAnswer(
        (_) async => const Result.failure(Failure.network('offline')),
      );
      when(() => authRepo.currentUser).thenReturn(authUser);

      await cubit.load();

      expect(
        cubit.state,
        const ProfileState.loaded(
          authProfile,
          loadFailure: Failure.network('offline'),
        ),
      );
    },
  );

  test('reload from loaded does not emit loading', () async {
    when(
      () => profileRepo.getProfile(),
    ).thenAnswer((_) async => const Result.success(firestoreProfile));

    await cubit.load();

    when(
      () => profileRepo.getProfile(),
    ).thenAnswer((_) async => const Result.failure(Failure.network('offline')));
    when(() => authRepo.currentUser).thenReturn(authUser);

    final states = <ProfileState>[];
    final sub = cubit.stream.listen(states.add);
    await cubit.load();
    await sub.cancel();

    expect(states.whereType<ProfileLoading>(), isEmpty);
    expect(
      cubit.state,
      const ProfileState.loaded(
        authProfile,
        loadFailure: Failure.network('offline'),
      ),
    );
  });
}
