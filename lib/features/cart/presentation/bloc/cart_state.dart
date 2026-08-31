part of 'cart_bloc.dart';

@freezed
sealed class CartState with _$CartState {
  const CartState._();

  const factory CartState.loading() = CartLoading;

  const factory CartState.loaded({
    required Cart cart,
    Failure? actionFailure,
    @Default(0) int addSuccessSignal,
    @Default(0) int removeSuccessSignal,
  }) = CartLoaded;

  const factory CartState.error(Failure failure) = CartError;

  int get itemCount => switch (this) {
    CartLoaded(:final cart) => cart.itemCount,
    _ => 0,
  };
}
