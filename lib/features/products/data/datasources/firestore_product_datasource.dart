import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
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
  }) async {
    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      Query<Map<String, dynamic>> query = db
          .collection(AppConstants.productsCollection)
          .where('categoryId', isEqualTo: categoryId)
          .orderBy(FieldPath.documentId)
          .limit(AppConstants.productPageSize + 1);

      if (startAfterId != null && startAfterId.isNotEmpty) {
        query = query.startAfter([startAfterId]);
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
  Future<List<ProductDto>> search(String query) async {
    final tokens = tokenizeProductSearch(query);
    if (tokens.isEmpty) return const [];

    final db = firestore;
    if (db == null) {
      throw const ServerException('Firebase not configured');
    }

    try {
      final primary = tokens.first;
      final snap = await db
          .collection(AppConstants.productsCollection)
          .where('searchTokens', arrayContains: primary)
          .limit(AppConstants.productPageSize)
          .get();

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
