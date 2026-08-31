import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/checkout_config_dto.dart';

/// Raw Firestore I/O for `config/checkout`.
class FirestoreCheckoutConfigDataSource {
  FirestoreCheckoutConfigDataSource({this.firestore});

  final FirebaseFirestore? firestore;

  Stream<CheckoutConfigDto> watchConfig() {
    final db = firestore;
    if (db == null) {
      return Stream.error(const ServerException('Firebase not configured'));
    }

    return _doc(db).snapshots().map((snap) {
      final data = snap.data();
      if (!snap.exists || data == null) {
        throw const NotFoundException('Checkout config not found');
      }
      return CheckoutConfigDto.fromJson(data);
    }).handleError((Object error, StackTrace stack) {
      Error.throwWithStackTrace(_mapError(error), stack);
    });
  }

  static DocumentReference<Map<String, dynamic>> _doc(FirebaseFirestore db) {
    return db
        .collection(AppConstants.configCollection)
        .doc(AppConstants.checkoutConfigDocId);
  }

  AppException _mapError(Object error) {
    if (error is AppException) return error;
    if (error is FirebaseException) return _mapFirebaseException(error);
    return UnknownException(error.toString());
  }

  AppException _mapFirebaseException(FirebaseException e) {
    return switch (e.code) {
      'permission-denied' => PermissionException(
        e.message ?? 'Permission denied',
      ),
      'unavailable' ||
      'deadline-exceeded' => NetworkException(e.message ?? 'Network error'),
      'not-found' => NotFoundException(e.message ?? 'Checkout config not found'),
      _ => ServerException(e.message ?? e.code),
    };
  }
}
