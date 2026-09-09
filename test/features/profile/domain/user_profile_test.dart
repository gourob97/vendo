import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/profile/domain/entities/user_profile.dart';

void main() {
  test('initials from two-word display name', () {
    const profile = UserProfile(
      uid: 'u1',
      email: 'ada@example.com',
      displayName: 'Ada Lovelace',
    );
    expect(profile.initials, 'AL');
  });

  test('initials from single-word display name', () {
    const profile = UserProfile(
      uid: 'u1',
      email: 'ada@example.com',
      displayName: 'Ada',
    );
    expect(profile.initials, 'A');
  });

  test('initials fall back to email when name is blank', () {
    const profile = UserProfile(
      uid: 'u1',
      email: 'ada@example.com',
      displayName: '  ',
    );
    expect(profile.initials, 'A');
  });

  test('initials are question mark when name and email are blank', () {
    const profile = UserProfile(uid: 'u1', email: '');
    expect(profile.initials, '?');
  });

  test('hasPhoto is false for blank urls', () {
    const profile = UserProfile(uid: 'u1', email: 'a@b.com', photoUrl: '  ');
    expect(profile.hasPhoto, isFalse);
  });
}
