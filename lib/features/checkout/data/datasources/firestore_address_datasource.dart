import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/address_dto.dart';

/// Raw Firestore I/O for `users/{uid}/addresses/{id}`.
class FirestoreAddressDataSource {
  FirestoreAddressDataSource({this.firestore, this.firebaseAuth});

  final FirebaseFirestore? firestore;
  final FirebaseAuth? firebaseAuth;

  Stream<List<AddressDto>> watchAddresses() {
    final db = firestore;
    final auth = firebaseAuth;
    if (db == null || auth == null) {
      return Stream.value(const []);
    }

    return Stream<List<AddressDto>>.multi((listener) {
      StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? addressSub;

      void listenToAddresses(String? uid) {
        unawaited(addressSub?.cancel());
        addressSub = null;
        if (uid == null || uid.isEmpty) {
          listener.add(const []);
          return;
        }
        addressSub = _collection(db, uid).snapshots().listen(
          (snap) {
            listener.add([
              for (final doc in snap.docs)
                AddressDto.fromJson(doc.id, doc.data()),
            ]);
          },
          onError: (Object error, StackTrace stack) {
            listener.addError(_mapError(error), stack);
          },
        );
      }

      final authSub = auth.authStateChanges().listen(
        (user) => listenToAddresses(user?.uid),
        onError: (Object error, StackTrace stack) {
          listener.addError(_mapError(error), stack);
        },
      );

      listener
        ..onPause = () {
          authSub.pause();
          addressSub?.pause();
        }
        ..onResume = () {
          authSub.resume();
          addressSub?.resume();
        }
        ..onCancel = () async {
          await addressSub?.cancel();
          await authSub.cancel();
        };
    });
  }

  Future<AddressDto> getById(String id) async {
    final db = firestore;
    final uid = _requireUid();
    try {
      final snap = await _collection(db!, uid).doc(id).get();
      final data = snap.data();
      if (!snap.exists || data == null) {
        throw const NotFoundException('Address not found');
      }
      return AddressDto.fromJson(snap.id, data);
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> save(AddressDto dto) async {
    final db = firestore;
    final uid = _requireUid();
    final col = _collection(db!, uid);
    final isNew = dto.id.trim().isEmpty;
    final ref = isNew ? col.doc() : col.doc(dto.id);

    try {
      var isDefault = dto.isDefault;
      if (isNew && !isDefault) {
        final existing = await col.limit(1).get();
        if (existing.docs.isEmpty) isDefault = true;
      }

      final batch = db.batch();
      if (isDefault) {
        final defaults = await col.where('isDefault', isEqualTo: true).get();
        for (final doc in defaults.docs) {
          if (doc.id == ref.id) continue;
          batch.update(doc.reference, {'isDefault': false});
        }
      }

      final payload = {
        ...dto.toJson(),
        'isDefault': isDefault,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      batch.set(ref, payload, SetOptions(merge: true));
      await batch.commit();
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

  static CollectionReference<Map<String, dynamic>> _collection(
    FirebaseFirestore db,
    String uid,
  ) {
    return db
        .collection(AppConstants.usersCollection)
        .doc(uid)
        .collection(AppConstants.addressesSubcollection);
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
      'not-found' => NotFoundException(e.message ?? 'Address not found'),
      _ => ServerException(e.message ?? e.code),
    };
  }
}
