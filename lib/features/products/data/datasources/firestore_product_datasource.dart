import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/product_filter.dart';
import '../../domain/entities/product_sort.dart';
import '../models/category_dto.dart';
import '../models/product_dto.dart';

/// Raw Firestore I/O for catalog collections (products, categories).
class FirestoreProductDataSource {
  FirestoreProductDataSource({this.firestore});

  final FirebaseFirestore? firestore;

  Future<List<ProductDto>> getFeatured() async {
    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final snap = await db
          .collection(AppConstants.productsCollection)
          .where('isFeatured', isEqualTo: true)
          .limit(AppConstants.featuredProductsLimit)
          .get();
      return snap.docs
          .map((doc) => ProductDto.fromJson(doc.id, doc.data()))
          .toList()
        ..sort((a, b) => a.featuredSortOrder.compareTo(b.featuredSortOrder));
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<ProductDtoPage> getByCategory(
    String categoryId, {
    String? startAfterId,
    ProductSort sort = ProductSort.newest,
    ProductFilter filter = ProductFilter.empty,
  }) async {
    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final order = productListOrderBy(
        sort,
        hasPriceBounds: filter.hasPriceBounds,
      );
      Query<Map<String, dynamic>> query = db
          .collection(AppConstants.productsCollection)
          .where('categoryId', isEqualTo: categoryId);
      query = _applyPriceBounds(query, filter);
      query = query
          .orderBy(order.field, descending: order.descending)
          .orderBy(FieldPath.documentId, descending: order.descending)
          .limit(AppConstants.productPageSize + 1);

      final cursorId = startAfterId?.trim();
      if (cursorId != null && cursorId.isNotEmpty) {
        final cursorSnap = await db
            .collection(AppConstants.productsCollection)
            .doc(cursorId)
            .get();
        if (!cursorSnap.exists) {
          throw const NotFoundException('Product cursor not found');
        }
        query = query.startAfterDocument(cursorSnap);
      }

      final snap = await query.get();
      final docs = snap.docs;
      final hasMore = docs.length > AppConstants.productPageSize;
      final pageDocs = hasMore
          ? docs.sublist(0, AppConstants.productPageSize)
          : docs;
      return ProductDtoPage(
        items: [
          for (final doc in pageDocs) ProductDto.fromJson(doc.id, doc.data()),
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

  Future<ProductDto> getById(String id) async {
    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final doc = await db
          .collection(AppConstants.productsCollection)
          .doc(id)
          .get();
      final data = doc.data();
      if (!doc.exists || data == null) {
        throw const NotFoundException('Product not found');
      }
      return ProductDto.fromJson(doc.id, data);
    } on NotFoundException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  /// Token search (5.1): `array-contains` on first token; remaining tokens
  /// refined client-side. Empty token list → empty result (no query).
  /// Optional [filter] adds category (5.2) and price bounds (5.3).
  Future<List<ProductDto>> search(
    String query, {
    ProductFilter filter = ProductFilter.empty,
  }) async {
    final tokens = tokenizeProductSearch(query);
    if (tokens.isEmpty) return const [];

    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final primary = tokens.first;
      Query<Map<String, dynamic>> queryRef = db
          .collection(AppConstants.productsCollection)
          .where('searchTokens', arrayContains: primary);
      final categoryId = filter.categoryId?.trim();
      if (categoryId != null && categoryId.isNotEmpty) {
        queryRef = queryRef.where('categoryId', isEqualTo: categoryId);
      }
      queryRef = _applyPriceBounds(queryRef, filter);
      if (filter.hasPriceBounds) {
        queryRef = queryRef.orderBy('priceCents');
      }
      final snap = await queryRef.limit(AppConstants.productPageSize).get();

      final remaining = tokens.skip(1).toList();
      final results = <ProductDto>[];
      for (final doc in snap.docs) {
        final data = doc.data();
        if (remaining.isNotEmpty) {
          final docTokens = _readSearchTokens(data['searchTokens']);
          if (!_containsAllTokens(docTokens, remaining)) continue;
        }
        results.add(ProductDto.fromJson(doc.id, data));
      }
      return results;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<List<CategoryDto>> getCategories() async {
    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final snap = await db
          .collection(AppConstants.categoriesCollection)
          .orderBy('sortOrder')
          .get();
      return snap.docs
          .map((doc) => CategoryDto.fromJson(doc.id, doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Query<Map<String, dynamic>> _applyPriceBounds(
    Query<Map<String, dynamic>> query,
    ProductFilter filter,
  ) {
    var next = query;
    final min = filter.minPriceCents;
    final max = filter.maxPriceCents;
    if (min != null) {
      next = next.where('priceCents', isGreaterThanOrEqualTo: min);
    }
    if (max != null) {
      next = next.where('priceCents', isLessThanOrEqualTo: max);
    }
    return next;
  }

  AppException _mapFirebaseException(FirebaseException e) {
    return switch (e.code) {
      'permission-denied' => PermissionException(
        e.message ?? 'Permission denied',
      ),
      'unavailable' ||
      'deadline-exceeded' => NetworkException(e.message ?? 'Network error'),
      'failed-precondition' => ServerException(
        _failedPreconditionMessage(e.message),
      ),
      _ => ServerException(e.message ?? e.code),
    };
  }
}

/// Sort field for category lists (3.6, 5.3). Price bounds force `priceCents`.
({String field, bool descending}) productListOrderBy(
  ProductSort sort, {
  required bool hasPriceBounds,
}) {
  if (hasPriceBounds) {
    return (field: 'priceCents', descending: sort == ProductSort.priceHighLow);
  }
  return switch (sort) {
    ProductSort.newest => (field: 'createdAt', descending: true),
    ProductSort.priceLowHigh => (field: 'priceCents', descending: false),
    ProductSort.priceHighLow => (field: 'priceCents', descending: true),
  };
}

String _failedPreconditionMessage(String? raw) {
  final message = raw ?? '';
  if (message.contains('index')) {
    return "This list isn't ready yet. Try again in a moment.";
  }
  return message.isEmpty ? 'Query failed' : message;
}

/// Lowercases [input], splits on non-alphanumeric, drops empties.
List<String> tokenizeProductSearch(String input) {
  final lower = input.toLowerCase().trim();
  if (lower.isEmpty) return const [];
  return [
    for (final part in lower.split(RegExp(r'[^a-z0-9]+')))
      if (part.isNotEmpty) part,
  ];
}

Set<String> _readSearchTokens(Object? raw) {
  if (raw is! List) return {};
  return {
    for (final item in raw)
      if (item is String && item.isNotEmpty) item.toLowerCase(),
  };
}

bool _containsAllTokens(Set<String> haystack, List<String> needles) {
  for (final token in needles) {
    if (!haystack.contains(token)) return false;
  }
  return true;
}
