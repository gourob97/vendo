import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_detail.dart';
import '../../domain/entities/product_filter.dart';
import '../../domain/entities/product_page.dart';
import '../../domain/entities/product_sort.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/firestore_product_datasource.dart';
import '../mappers/category_mapper.dart';
import '../mappers/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._dataSource);

  final FirestoreProductDataSource _dataSource;

  @override
  Future<Result<List<Product>>> getFeatured() async {
    try {
      final dtos = await _dataSource.getFeatured();
      return Result.success(dtos.map(ProductMapper.toEntity).toList());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<ProductPage>> getByCategory(
    String categoryId, {
    String? startAfterId,
    ProductSort sort = ProductSort.newest,
    ProductFilter filter = ProductFilter.empty,
  }) async {
    try {
      final page = await _dataSource.getByCategory(
        categoryId,
        startAfterId: startAfterId,
        sort: sort,
        filter: filter,
      );
      return Result.success(
        ProductPage(
          items: page.items.map(ProductMapper.toEntity).toList(),
          nextCursor: page.nextCursor,
        ),
      );
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFound(e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<ProductDetail>> getById(String id) async {
    try {
      final dto = await _dataSource.getById(id);
      return Result.success(ProductMapper.toDetail(dto));
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFound(e.message));
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<List<Category>>> getCategories() async {
    try {
      final dtos = await _dataSource.getCategories();
      return Result.success(dtos.map(CategoryMapper.toEntity).toList());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<List<Product>>> search(
    String query, {
    ProductFilter filter = ProductFilter.empty,
  }) async {
    try {
      final dtos = await _dataSource.search(query, filter: filter);
      return Result.success(dtos.map(ProductMapper.toEntity).toList());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }
}
