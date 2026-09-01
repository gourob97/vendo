import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/firestore_cart_datasource.dart';
import '../mappers/cart_mapper.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._dataSource);

  final FirestoreCartDataSource _dataSource;

  @override
  Stream<Result<Cart>> watchCart() async* {
    try {
      await for (final dto in _dataSource.watchCart()) {
        yield Result.success(CartMapper.toEntity(dto));
      }
    } on NetworkException catch (e) {
      yield Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      yield Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      yield Result.failure(Failure.auth(e.message));
    } on ServerException catch (e) {
      yield Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      yield Result.failure(Failure.unknown(e.message));
    } catch (e) {
      yield Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<Unit>> addItem(CartItem item) {
    return _guard(() => _dataSource.addItem(CartMapper.toDto(item)));
  }

  @override
  Future<Result<Unit>> setQuantity(String lineId, int quantity) {
    return _guard(() => _dataSource.setQuantity(lineId, quantity));
  }

  @override
  Future<Result<Unit>> removeItem(String lineId) {
    return _guard(() => _dataSource.removeItem(lineId));
  }

  @override
  Future<Result<Cart>> getCart() {
    return _guardValue(() async {
      final dto = await _dataSource.getCart();
      return CartMapper.toEntity(dto);
    });
  }

  @override
  Future<Result<Unit>> clearCart() {
    return _guard(() => _dataSource.clearCart());
  }

  Future<Result<T>> _guardValue<T>(Future<T> Function() action) async {
    try {
      return Result.success(await action());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on StockException catch (e) {
      return Result.failure(Failure.stock(e.message));
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFound(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }

  Future<Result<Unit>> _guard(Future<void> Function() action) async {
    try {
      await action();
      return const Result.success(Unit());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on StockException catch (e) {
      return Result.failure(Failure.stock(e.message));
    } on NotFoundException catch (e) {
      return Result.failure(Failure.notFound(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }
}
