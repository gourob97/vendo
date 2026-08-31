import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/cart.dart';
import '../../domain/repositories/cart_repository.dart';

part 'cart_bloc.freezed.dart';
part 'cart_event.dart';
part 'cart_state.dart';

/// App-scoped cart — badge + add-from-detail (ARCHITECTURE §6 / §18).
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc({required this.cartRepository})
    : super(const CartState.loading()) {
    on<CartStarted>(_onStarted, transformer: restartable());
    on<CartItemAdded>(_onItemAdded);
    on<CartQuantityChanged>(_onQuantityChanged);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartUndoRemoveRequested>(_onUndoRemoveRequested);
    on<CartActionFailureCleared>(_onActionFailureCleared);
  }

  final CartRepository cartRepository;

  final StreamController<_CartFeedback> _feedback =
      StreamController<_CartFeedback>.broadcast();

  Cart _latestCart = const Cart();
  CartItem? _lastRemoved;
  int _addSuccessSignal = 0;
  int _removeSuccessSignal = 0;

  @override
  Future<void> close() async {
    await _feedback.close();
    return super.close();
  }

  Future<void> _onStarted(CartStarted event, Emitter<CartState> emit) async {
    emit(const CartState.loading());
    await emit.forEach<Object>(
      _cartEvents(),
      onData: _onCartEvent,
      onError: (_, _) => const CartState.error(Failure.unknown()),
    );
  }

  CartState _onCartEvent(Object event) {
    if (event is _ResultCart) {
      return event.result.when(
        success: (cart) {
          _latestCart = cart;
          return _loaded();
        },
        failure: CartState.error,
      );
    }
    if (event is _CartAdded) {
      _addSuccessSignal++;
      return _loaded();
    }
    if (event is _CartRemoved) {
      _removeSuccessSignal++;
      return _loaded();
    }
    if (event is _CartActionFailure) {
      return _loaded(actionFailure: event.failure);
    }
    if (event is _CartActionCleared) {
      return _loaded();
    }
    return state;
  }

  Stream<Object> _cartEvents() {
    return Stream<Object>.multi((listener) {
      final cartSub = cartRepository.watchCart().listen(
        (result) => listener.add(_ResultCart(result)),
        onError: listener.addError,
      );
      final feedSub = _feedback.stream.listen(listener.add);
      listener
        ..onPause = () {
          cartSub.pause();
          feedSub.pause();
        }
        ..onResume = () {
          cartSub.resume();
          feedSub.resume();
        }
        ..onCancel = () {
          unawaited(cartSub.cancel());
          unawaited(feedSub.cancel());
        };
    });
  }

  Future<void> _onItemAdded(CartItemAdded event, Emitter<CartState> _) async {
    final result = await cartRepository.addItem(event.item);
    _pushResult(result, onSuccess: () => _feedback.add(const _CartAdded()));
  }

  Future<void> _onQuantityChanged(
    CartQuantityChanged event,
    Emitter<CartState> _,
  ) async {
    final result = await cartRepository.setQuantity(
      event.lineId,
      event.quantity,
    );
    _pushResult(result);
  }

  Future<void> _onItemRemoved(
    CartItemRemoved event,
    Emitter<CartState> _,
  ) async {
    CartItem? removed;
    for (final item in _latestCart.items) {
      if (item.id == event.lineId) {
        removed = item;
        break;
      }
    }
    final result = await cartRepository.removeItem(event.lineId);
    _pushResult(
      result,
      onSuccess: () {
        _lastRemoved = removed;
        _latestCart = Cart(
          items: [
            for (final item in _latestCart.items)
              if (item.id != event.lineId) item,
          ],
        );
        _feedback.add(const _CartRemoved());
      },
    );
  }

  Future<void> _onUndoRemoveRequested(
    CartUndoRemoveRequested event,
    Emitter<CartState> _,
  ) async {
    final item = _lastRemoved;
    if (item == null) return;
    _lastRemoved = null;
    final result = await cartRepository.addItem(item);
    _pushResult(result);
  }

  void _onActionFailureCleared(
    CartActionFailureCleared event,
    Emitter<CartState> _,
  ) {
    if (!_feedback.isClosed) {
      _feedback.add(const _CartActionCleared());
    }
  }

  void _pushResult(Result<Unit> result, {void Function()? onSuccess}) {
    result.when(
      success: (_) {
        onSuccess?.call();
      },
      failure: (failure) {
        if (!_feedback.isClosed) {
          _feedback.add(_CartActionFailure(failure));
        }
      },
    );
  }

  CartState _loaded({Failure? actionFailure}) {
    return CartState.loaded(
      cart: _latestCart,
      actionFailure: actionFailure,
      addSuccessSignal: _addSuccessSignal,
      removeSuccessSignal: _removeSuccessSignal,
    );
  }
}

final class _ResultCart {
  const _ResultCart(this.result);

  final Result<Cart> result;
}

sealed class _CartFeedback {
  const _CartFeedback();
}

final class _CartAdded extends _CartFeedback {
  const _CartAdded();
}

final class _CartRemoved extends _CartFeedback {
  const _CartRemoved();
}

final class _CartActionFailure extends _CartFeedback {
  const _CartActionFailure(this.failure);

  final Failure failure;
}

final class _CartActionCleared extends _CartFeedback {
  const _CartActionCleared();
}
