import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/cart_dto.dart';

/// Raw Firestore I/O for `carts/{uid}` (and product stock reads on write).
class FirestoreCartDataSource {
  FirestoreCartDataSource({this.firestore, this.firebaseAuth});

  final FirebaseFirestore? firestore;
  final FirebaseAuth? firebaseAuth;

  Stream<CartDto> watchCart() {
    final db = firestore;
    final auth = firebaseAuth;
    if (db == null || auth == null) {
      return Stream.value(const CartDto());
    }

    return Stream<CartDto>.multi((listener) {
      StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? cartSub;

      void listenToCart(String? uid) {
        unawaited(cartSub?.cancel());
        cartSub = null;
        if (uid == null || uid.isEmpty) {
          listener.add(const CartDto());
          return;
        }
        cartSub = db
            .collection(AppConstants.cartsCollection)
            .doc(uid)
            .snapshots()
            .listen(
              (snap) {
                final data = snap.data();
                if (!snap.exists || data == null) {
                  listener.add(const CartDto());
                  return;
                }
                listener.add(CartDto.fromJson(data));
              },
              onError: (Object error, StackTrace stack) {
                listener.addError(_mapError(error), stack);
              },
            );
      }

      final authSub = auth.authStateChanges().listen(
        (user) => listenToCart(user?.uid),
        onError: (Object error, StackTrace stack) {
          listener.addError(_mapError(error), stack);
        },
      );

      listener
        ..onPause = () {
          authSub.pause();
          cartSub?.pause();
        }
        ..onResume = () {
          authSub.resume();
          cartSub?.resume();
        }
        ..onCancel = () async {
          await cartSub?.cancel();
          await authSub.cancel();
        };
    });
  }

  Future<void> addItem(CartItemDto item) {
    final lineId = item.id.isEmpty
        ? '${item.productId}__${item.variantId}'
        : item.id;
    return _updateLine(
      productId: item.productId,
      variantId: item.variantId,
      lineId: lineId,
      resolveQuantity: (current) => current + item.quantity,
      buildPayload: (quantity) => item.toJson()..['quantity'] = quantity,
    );
  }

  Future<void> setQuantity(String lineId, int quantity) async {
    if (quantity <= 0) {
      return removeItem(lineId);
    }
    return _updateExistingLine(
      lineId: lineId,
      resolveQuantity: (_) => quantity,
    );
  }

  Future<CartDto> getCart() async {
    final db = firestore;
    final uid = _requireUid();
    try {
      final snap = await db!
          .collection(AppConstants.cartsCollection)
          .doc(uid)
          .get();
      final data = snap.data();
      if (!snap.exists || data == null) return const CartDto();
      return CartDto.fromJson(data);
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> clearCart() async {
    final db = firestore;
    final uid = _requireUid();
    final cartRef = db!.collection(AppConstants.cartsCollection).doc(uid);

    try {
      await db.runTransaction((transaction) async {
        final cartSnap = await transaction.get(cartRef);
        _commitItems(transaction, cartRef, cartSnap, <String, dynamic>{});
      });
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> removeItem(String lineId) async {
    final db = firestore;
    final uid = _requireUid();
    final cartRef = db!
        .collection(AppConstants.cartsCollection)
        .doc(uid);

    try {
      await db.runTransaction((transaction) async {
        final cartSnap = await transaction.get(cartRef);
        final items = _itemsMap(cartSnap.data());
        items.remove(lineId);
        _commitItems(transaction, cartRef, cartSnap, items);
      });
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> _updateExistingLine({
    required String lineId,
    required int Function(int current) resolveQuantity,
  }) async {
    final db = firestore;
    final uid = _requireUid();
    final cartRef = db!
        .collection(AppConstants.cartsCollection)
        .doc(uid);

    try {
      await db.runTransaction((transaction) async {
        final cartSnap = await transaction.get(cartRef);
        final items = _itemsMap(cartSnap.data());
        final existing = items[lineId];
        if (existing is! Map) return;
        final existingMap = Map<String, dynamic>.from(existing);

        final current = _readInt(existingMap['quantity']);
        final productId = existingMap['productId'] as String? ?? '';
        final variantId = existingMap['variantId'] as String? ?? '';
        final newQty = resolveQuantity(current);

        final productSnap = await transaction.get(
          db.collection(AppConstants.productsCollection).doc(productId),
        );
        if (!productSnap.exists) {
          throw const NotFoundException('Product not found');
        }
        final stock = _stockForVariant(productSnap.data(), productId, variantId);
        if (newQty > stock) {
          throw StockException('Only $stock available');
        }

        if (newQty <= 0) {
          items.remove(lineId);
        } else {
          items[lineId] = {...existingMap, 'quantity': newQty};
        }
        _commitItems(transaction, cartRef, cartSnap, items);
      });
    } on AppException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<void> _updateLine({
    required String productId,
    required String variantId,
    required String lineId,
    required int Function(int current) resolveQuantity,
    required Map<String, dynamic> Function(int quantity) buildPayload,
  }) async {
    final db = firestore;
    final uid = _requireUid();
    final cartRef = db!
        .collection(AppConstants.cartsCollection)
        .doc(uid);
    final productRef = db
        .collection(AppConstants.productsCollection)
        .doc(productId);

    try {
      await db.runTransaction((transaction) async {
        final productSnap = await transaction.get(productRef);
        if (!productSnap.exists) {
          throw const NotFoundException('Product not found');
        }
        final stock = _stockForVariant(
          productSnap.data(),
          productId,
          variantId,
        );

        final cartSnap = await transaction.get(cartRef);
        final items = _itemsMap(cartSnap.data());
        final existing = items[lineId];
        final current = existing is Map
            ? _readInt(existing['quantity'])
            : 0;
        final newQty = resolveQuantity(current);
        if (newQty > stock) {
          throw StockException('Only $stock available');
        }
        if (newQty <= 0) {
          items.remove(lineId);
        } else {
          items[lineId] = buildPayload(newQty);
        }
        _commitItems(transaction, cartRef, cartSnap, items);
      });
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

  /// Replaces the `items` map. [SetOptions.merge] cannot be used here —
  /// Firestore merges nested maps, so omitted line keys would stay on the doc.
  static void _commitItems(
    Transaction transaction,
    DocumentReference<Map<String, dynamic>> cartRef,
    DocumentSnapshot<Map<String, dynamic>> cartSnap,
    Map<String, dynamic> items,
  ) {
    final payload = {
      'items': items,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (cartSnap.exists) {
      transaction.update(cartRef, payload);
    } else {
      transaction.set(cartRef, payload);
    }
  }

  static Map<String, dynamic> _itemsMap(Map<String, dynamic>? data) {
    final raw = data?['items'];
    if (raw is! Map) return <String, dynamic>{};
    return Map<String, dynamic>.from(raw);
  }

  static int _stockForVariant(
    Map<String, dynamic>? product,
    String productId,
    String variantId,
  ) {
    if (product == null) return 0;
    final variants = product['variants'];
    if (variants is! List || variants.isEmpty) {
      return _readInt(product['stockQty']);
    }
    for (var i = 0; i < variants.length; i++) {
      final row = variants[i];
      if (row is! Map) continue;
      final rawId = (row['id'] as String?)?.trim() ?? '';
      final id = rawId.isEmpty ? '$productId-$i' : rawId;
      if (id == variantId) {
        return _readInt(row['stockQty']);
      }
    }
    return 0;
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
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
      _ => ServerException(e.message ?? e.code),
    };
  }
}
