import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/order_number.dart';
import '../models/order_dto.dart';

/// Raw Firestore I/O for `orders/{id}`.
class FirestoreOrderDataSource {
  FirestoreOrderDataSource({this.firestore, this.firebaseAuth});

  final FirebaseFirestore? firestore;
  final FirebaseAuth? firebaseAuth;

  Future<OrderDto> create(OrderDto draft) async {
    final db = firestore;
    final uid = _requireUid();
    final ref = db!.collection(AppConstants.ordersCollection).doc();
    final now = DateTime.now().toUtc();
    final dto = OrderDto(
      id: ref.id,
      orderNumber: OrderNumber.fromDocId(ref.id, now),
      userId: uid,
      status: 'placed',
      items: draft.items,
      address: draft.address,
      subtotalCents: draft.subtotalCents,
      shippingCents: draft.shippingCents,
      taxCents: draft.taxCents,
      totalCents: draft.totalCents,
      paymentId: draft.paymentId,
      createdAt: now,
    );

    try {
      await ref.set({
        ...dto.toJson(),
        'createdAt': FieldValue.serverTimestamp(),
      });
      return dto;
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<OrderDto?> findByPaymentId(String paymentId) async {
    final db = firestore;
    final uid = _requireUid();
    final id = paymentId.trim();
    if (id.isEmpty) return null;
    try {
      final snap = await db!
          .collection(AppConstants.ordersCollection)
          .where('userId', isEqualTo: uid)
          .where('paymentId', isEqualTo: id)
          .limit(1)
          .get();
      if (snap.docs.isEmpty) return null;
      final doc = snap.docs.first;
      final data = doc.data();
      return OrderDto.fromJson(doc.id, {
        ...data,
        'createdAt': _readDateTime(data['createdAt']),
      });
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<OrderDto> getById(String id) async {
    final db = firestore;
    _requireUid();
    try {
      final snap = await db!
          .collection(AppConstants.ordersCollection)
          .doc(id)
          .get();
      final data = snap.data();
      if (!snap.exists || data == null) {
        throw const NotFoundException('Order not found');
      }
      return OrderDto.fromJson(snap.id, {
        ...data,
        'createdAt': _readDateTime(data['createdAt']),
      });
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  /// Live `orders/{id}` snapshots. Missing docs throw [NotFoundException].
  Stream<OrderDto> watchById(String id) {
    final db = firestore;
    final trimmed = id.trim();
    if (trimmed.isEmpty) {
      return Stream.error(const NotFoundException('Order not found'));
    }
    try {
      _requireUid();
    } on AppException catch (e) {
      return Stream.error(e);
    }
    if (db == null) {
      return Stream.error(const ServerException('Firebase not configured'));
    }

    return db
        .collection(AppConstants.ordersCollection)
        .doc(trimmed)
        .snapshots()
        .map((snap) {
          final data = snap.data();
          if (!snap.exists || data == null) {
            throw const NotFoundException('Order not found');
          }
          return OrderDto.fromJson(snap.id, {
            ...data,
            'createdAt': _readDateTime(data['createdAt']),
          });
        })
        .handleError((Object error, StackTrace stack) {
          Error.throwWithStackTrace(_mapStreamError(error), stack);
        });
  }

  /// Current user's orders, newest first. Pass [startAfterId] for the next page.
  Future<OrderDtoPage> listMine({String? startAfterId}) async {
    final db = firestore;
    final uid = _requireUid();
    try {
      Query<Map<String, dynamic>> query = db!
          .collection(AppConstants.ordersCollection)
          .where('userId', isEqualTo: uid)
          .orderBy('createdAt', descending: true)
          .limit(AppConstants.orderPageSize + 1);

      final cursorId = startAfterId?.trim();
      if (cursorId != null && cursorId.isNotEmpty) {
        final cursorSnap = await db
            .collection(AppConstants.ordersCollection)
            .doc(cursorId)
            .get();
        if (!cursorSnap.exists) {
          throw const NotFoundException('Order cursor not found');
        }
        query = query.startAfterDocument(cursorSnap);
      }

      final snap = await query.get();
      final docs = snap.docs;
      final hasMore = docs.length > AppConstants.orderPageSize;
      final pageDocs = hasMore
          ? docs.sublist(0, AppConstants.orderPageSize)
          : docs;
      return OrderDtoPage(
        items: [
          for (final doc in pageDocs)
            OrderDto.fromJson(doc.id, {
              ...doc.data(),
              'createdAt': _readDateTime(doc.data()['createdAt']),
            }),
        ],
        nextCursor: hasMore ? pageDocs.last.id : null,
      );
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

  static DateTime? _readDateTime(Object? value) {
    if (value is DateTime) return value;
    if (value is Timestamp) return value.toDate();
    return null;
  }

  AppException _mapStreamError(Object error) {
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
      'not-found' => NotFoundException(e.message ?? 'Order not found'),
      _ => ServerException(e.message ?? e.code),
    };
  }
}
