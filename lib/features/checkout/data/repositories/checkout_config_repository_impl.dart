import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/checkout_config.dart';
import '../../domain/repositories/checkout_config_repository.dart';
import '../datasources/firestore_checkout_config_datasource.dart';
import '../mappers/checkout_config_mapper.dart';

class CheckoutConfigRepositoryImpl implements CheckoutConfigRepository {
  CheckoutConfigRepositoryImpl(this._dataSource);

  final FirestoreCheckoutConfigDataSource _dataSource;

  @override
  Stream<Result<CheckoutConfig>> watchConfig() async* {
    try {
      await for (final dto in _dataSource.watchConfig()) {
        yield Result.success(CheckoutConfigMapper.toEntity(dto));
      }
    } on NetworkException catch (e) {
      yield Result.failure(Failure.network(e.message));
    } on PermissionException catch (e) {
      yield Result.failure(Failure.permission(e.message));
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
}
