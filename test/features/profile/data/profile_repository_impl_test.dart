import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vendo/core/error/exceptions.dart';
import 'package:vendo/core/error/failures.dart';
import 'package:vendo/core/error/result.dart';
import 'package:vendo/features/profile/data/models/user_profile_dto.dart';
import 'package:vendo/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:vendo/features/profile/domain/entities/user_profile.dart';

import '../../../helpers/mocks.dart';

void main() {
  late MockFirestoreProfileDataSource dataSource;
  late ProfileRepositoryImpl repo;

  setUp(() {
    dataSource = MockFirestoreProfileDataSource();
    repo = ProfileRepositoryImpl(dataSource);
  });

  test('getProfile maps DTO to entity', () async {
    when(() => dataSource.getProfile()).thenAnswer(
      (_) async => const UserProfileDto(
        uid: 'u1',
        email: 'ada@example.com',
        displayName: 'Ada Lovelace',
        photoUrl: 'https://img/a.jpg',
      ),
    );

    final result = await repo.getProfile();

    result.when(
      success: (profile) {
        expect(
          profile,
          const UserProfile(
            uid: 'u1',
            email: 'ada@example.com',
            displayName: 'Ada Lovelace',
            photoUrl: 'https://img/a.jpg',
          ),
        );
      },
      failure: (_) => fail('expected success'),
    );
  });

  test('NotFoundException maps to Failure.notFound', () async {
    when(
      () => dataSource.getProfile(),
    ).thenThrow(const NotFoundException('Profile not found'));

    final result = await repo.getProfile();

    expect(
      result,
      const Result<UserProfile>.failure(Failure.notFound('Profile not found')),
    );
  });

  test('AuthException maps to Failure.auth', () async {
    when(
      () => dataSource.getProfile(),
    ).thenThrow(const AuthException('Not signed in'));

    final result = await repo.getProfile();

    expect(
      result,
      const Result<UserProfile>.failure(Failure.auth('Not signed in')),
    );
  });
}
