import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_page.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/firestore_order_datasource.dart';
import '../mappers/order_mapper.dart';

class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._dataSource);

  final FirestoreOrderDataSource _dataSource;

  @override
  Future<Result<Order>> create(Order draft) {
    return _guard(() async {
      final dto = await _dataSource.create(OrderMapper.toDto(draft));
      return OrderMapper.toEntity(dto);
    });
  }

  @override
  Future<Result<Order>> getById(String id) {
    return _guardOrderRead(
      () => _dataSource.getById(id).then(OrderMapper.toEntity),
    );
  }

  @override
  Stream<Result<Order>> watchOrder(String id) async* {
    try {
      await for (final dto in _dataSource.watchById(id)) {
        yield Result.success(OrderMapper.toEntity(dto));
      }
    } on NetworkException catch (e) {
      yield Result.failure(Failure.network(e.message));
    } on PermissionException catch (_) {
      // Missing / foreign docs fail rules before exists==false is visible.
      yield const Result.failure(Failure.notFound('Order not found'));
    } on AuthException catch (e) {
      yield Result.failure(Failure.auth(e.message));
    } on NotFoundException catch (e) {
      yield Result.failure(Failure.notFound(e.message));
    } on ServerException catch (e) {
      yield Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      yield Result.failure(Failure.unknown(e.message));
    } catch (e) {
      yield Result.failure(Failure.unknown(e.toString()));
    }
  }

  @override
  Future<Result<Order?>> findByPaymentId(String paymentId) {
    return _guardNullable(() async {
      final dto = await _dataSource.findByPaymentId(paymentId);
      if (dto == null) return null;
      return OrderMapper.toEntity(dto);
    });
  }

  @override
  Future<Result<OrderPage>> listMine({String? startAfterId}) {
    return _guardPage(() async {
      final page = await _dataSource.listMine(startAfterId: startAfterId);
      return OrderPage(
        items: [for (final dto in page.items) OrderMapper.toEntity(dto)],
        nextCursor: page.nextCursor,
      );
    });
  }

  /// Single-order reads: permission-denied ≈ not found under owner-only rules.
  Future<Result<Order>> _guardOrderRead(Future<Order> Function() action) async {
    try {
      return Result.success(await action());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (_) {
      return const Result.failure(Failure.notFound('Order not found'));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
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

  Future<Result<Order?>> _guardNullable(Future<Order?> Function() action) async {
    try {
      return Result.success(await action());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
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

  Future<Result<Order>> _guard(Future<Order> Function() action) async {
    try {
      return Result.success(await action());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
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

  Future<Result<OrderPage>> _guardPage(Future<OrderPage> Function() action) async {
    try {
      return Result.success(await action());
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      return Result.failure(Failure.permission(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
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
