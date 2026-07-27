import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Domain-level error types mapped from exceptions in repositories.
///
/// UI and Blocs should only see [Failure] — never raw Firebase/Dio exceptions.
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network([
    @Default('No internet connection') String message,
  ]) = NetworkFailure;

  const factory Failure.auth([
    @Default('Authentication failed') String message,
  ]) = AuthFailure;

  const factory Failure.server([
    @Default('Something went wrong on our side') String message,
  ]) = ServerFailure;

  const factory Failure.notFound([
    @Default('Not found') String message,
  ]) = NotFoundFailure;

  const factory Failure.stock([
    @Default('Not enough stock') String message,
  ]) = StockFailure;

  const factory Failure.payment([
    @Default('Payment failed') String message,
  ]) = PaymentFailure;

  const factory Failure.permission([
    @Default('Permission denied') String message,
  ]) = PermissionFailure;

  const factory Failure.unknown([
    @Default('Something went wrong') String message,
  ]) = UnknownFailure;
}
