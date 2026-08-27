import 'failures.dart';

/// Success with no payload — Kotlin `Unit` / Swift `Void`.
final class Unit {
  const Unit();
}

/// Repository return type: success value **or** [Failure].
///
/// Native parallel: Swift `Result<T, Failure>` / Kotlin `Result`.
/// DataSources still throw [AppException]; repos map those here.
sealed class Result<T> {
  const Result();

  const factory Result.success(T data) = Success<T>;

  const factory Result.failure(Failure failure) = ResultFailure<T>;

  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  });
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) =>
      success(data);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Success<T> && other.data == data;

  @override
  int get hashCode => data.hashCode;
}

final class ResultFailure<T> extends Result<T> {
  const ResultFailure(this.failure);

  final Failure failure;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) =>
      failure(this.failure);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResultFailure<T> && other.failure == failure;

  @override
  int get hashCode => failure.hashCode;
}
