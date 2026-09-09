import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_profile_dto.dart';

/// Raw Firestore I/O for `users/{uid}`.
class FirestoreProfileDataSource {
  FirestoreProfileDataSource({this.firestore, this.firebaseAuth});

  final FirebaseFirestore? firestore;
  final FirebaseAuth? firebaseAuth;

  Future<UserProfileDto> getProfile() async {
    final db = firestore;
    final uid = _requireUid();
    try {
      final snap = await db!
          .collection(AppConstants.usersCollection)
          .doc(uid)
          .get();
      final data = snap.data();
      if (!snap.exists || data == null) {
        throw const NotFoundException('Profile not found');
      }
      return UserProfileDto.fromJson(snap.id, data);
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  String _requireUid() {
    if (firestore == null || firebaseAuth == null) {
      throw const ServerException('Firebase not configured');
    }
    final uid = firebaseAuth?.currentUser?.uid;
    if (uid == null || uid.isEmpty) {
      throw const AuthException('Not signed in');
    }
    return uid;
  }

  AppException _mapFirebaseException(FirebaseException e) {
    return switch (e.code) {
      'permission-denied' => PermissionException(
        e.message ?? 'Permission denied',
      ),
      'unavailable' ||
      'deadline-exceeded' => NetworkException(e.message ?? 'Network error'),
      'not-found' => NotFoundException(e.message ?? 'Profile not found'),
      _ => ServerException(e.message ?? e.code),
    };
  }
}
