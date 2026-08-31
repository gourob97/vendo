part of 'cart_bloc.dart';

@freezed
sealed class CartEvent with _$CartEvent {
  const factory CartEvent.started() = CartStarted;

  const factory CartEvent.itemAdded(CartItem item) = CartItemAdded;

  const factory CartEvent.quantityChanged({
    required String lineId,
    required int quantity,
  }) = CartQuantityChanged;

  const factory CartEvent.itemRemoved(String lineId) = CartItemRemoved;

  const factory CartEvent.undoRemoveRequested() = CartUndoRemoveRequested;

  const factory CartEvent.actionFailureCleared() = CartActionFailureCleared;
}
