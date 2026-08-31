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
