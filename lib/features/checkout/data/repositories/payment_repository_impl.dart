import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_api_datasource.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  PaymentRepositoryImpl(this._dataSource);

  final PaymentApiDataSource _dataSource;

  @override
  Future<Result<String>> process({required int amountCents}) async {
    try {
      final paymentId = await _dataSource.process(amountCents: amountCents);
      return Result.success(paymentId);
    } on NetworkException catch (e) {
      return Result.failure(Failure.network(e.message));
    } on PaymentException catch (e) {
      return Result.failure(Failure.payment(e.message));
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } on AppException catch (e) {
      return Result.failure(Failure.unknown(e.message));
    } catch (e) {
      return Result.failure(Failure.unknown(e.toString()));
    }
  }
}
