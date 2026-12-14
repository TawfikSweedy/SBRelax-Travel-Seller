import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';

sealed class Result<T> extends Equatable {
  const Result();

  R fold<R>(
    R Function(Failure failure) onError,
    R Function(T data) onSuccess,
  );
}

class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;

  @override
  R fold<R>(
    R Function(Failure failure) onError,
    R Function(T data) onSuccess,
  ) =>
      onSuccess(data);

  @override
  List<Object?> get props => [data];
}

class Error<T> extends Result<T> {
  const Error(this.failure);

  final Failure failure;

  @override
  R fold<R>(
    R Function(Failure failure) onError,
    R Function(T data) onSuccess,
  ) =>
      onError(failure);

  @override
  List<Object?> get props => [failure];
}
