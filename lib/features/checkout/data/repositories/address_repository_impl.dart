import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/address.dart';
import '../../domain/repositories/address_repository.dart';
import '../datasources/firestore_address_datasource.dart';
import '../mappers/address_mapper.dart';

class AddressRepositoryImpl implements AddressRepository {
  AddressRepositoryImpl(this._dataSource);

  final FirestoreAddressDataSource _dataSource;

  @override
  Stream<Result<List<Address>>> watchAddresses() async* {
    try {
      await for (final dtos in _dataSource.watchAddresses()) {
        yield Result.success(AddressMapper.toEntities(dtos));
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
  Future<Result<Address>> getById(String id) {
    return _guardValue(() async {
      final dto = await _dataSource.getById(id);
      return AddressMapper.toEntity(dto);
    });
  }

  @override
  Future<Result<Unit>> save(Address address) {
    return _guard(() => _dataSource.save(AddressMapper.toDto(address)));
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
