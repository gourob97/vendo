import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/connectivity_observer.dart';
import '../../../orders/domain/entities/order.dart';
import '../../domain/entities/address.dart';
import '../../domain/entities/checkout_config.dart';
import '../../domain/repositories/address_repository.dart';
import '../../domain/repositories/checkout_config_repository.dart';
import '../../domain/usecases/place_order_outcome.dart';
import '../../domain/usecases/place_order_use_case.dart';

part 'checkout_bloc.freezed.dart';
part 'checkout_event.dart';
part 'checkout_state.dart';

/// Checkout stepper: address → review → payment (7.1–7.8).
enum CheckoutStep { address, review, payment }

/// Route-scoped checkout. Address CRUD is [AddressFormCubit].
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc({
    required this.addressRepository,
    required this.checkoutConfigRepository,
    required this.placeOrderUseCase,
    this.connectivityObserver = const AlwaysOnlineObserver(),
  }) : super(const CheckoutState.loading()) {
    on<CheckoutStarted>(_onStarted, transformer: restartable());
    on<CheckoutAddressSelected>(_onAddressSelected);
    on<CheckoutContinueRequested>(_onContinueRequested);
    on<CheckoutStepRequested>(_onStepRequested);
    on<CheckoutActionFailureCleared>(_onActionFailureCleared);
    on<CheckoutPayRequested>(_onPayRequested, transformer: droppable());
    on<CheckoutPayFailureCleared>(_onPayFailureCleared);
  }

  final AddressRepository addressRepository;
  final CheckoutConfigRepository checkoutConfigRepository;
  final PlaceOrderUseCase placeOrderUseCase;
  final ConnectivityObserver connectivityObserver;

  final StreamController<_CheckoutFeedback> _feedback =
      StreamController<_CheckoutFeedback>.broadcast();

  List<Address> _addresses = const [];
  CheckoutConfig? _config;
  String? _selectedId;
  CheckoutStep _step = CheckoutStep.address;
  var _addressesReady = false;
  var _configReady = false;
  Failure? _fatal;
  var _isOnline = true;
  var _isPlacingOrder = false;
  String? _placedOrderId;
  String? _paymentId;
  Failure? _paymentFailure;

  @override
  Future<void> close() async {
    await _feedback.close();
    return super.close();
  }

  Future<void> _onStarted(
    CheckoutStarted event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(const CheckoutState.loading());
    _addresses = const [];
    _config = null;
    _selectedId = null;
    _step = CheckoutStep.address;
    _addressesReady = false;
    _configReady = false;
    _fatal = null;
    _isOnline = true;
    _isPlacingOrder = false;
    _placedOrderId = null;
    _paymentId = null;
    _paymentFailure = null;
    await emit.forEach<Object>(
      _checkoutEvents(),
      onData: _onCheckoutEvent,
      onError: (_, _) => const CheckoutState.error(Failure.unknown()),
    );
  }

  CheckoutState _onCheckoutEvent(Object event) {
    if (event is _ResultAddresses) {
      return event.result.when(
        success: (addresses) {
          _addresses = addresses;
          _selectedId = _pickSelected(addresses, _selectedId);
          _addressesReady = true;
          return _afterData();
        },
        failure: (failure) {
          _fatal = failure;
          return CheckoutState.error(failure);
        },
      );
    }
    if (event is _ResultConfig) {
      return event.result.when(
        success: (config) {
          _config = config;
          _configReady = true;
          return _afterData();
        },
        failure: (failure) {
          _fatal = failure;
          return CheckoutState.error(failure);
        },
      );
    }
    if (event is _OnlineChanged) {
      if (_isOnline == event.isOnline) return state;
      _isOnline = event.isOnline;
      return _afterData();
    }
    if (event is _CheckoutSelected) {
      _selectedId = event.id;
      return _loaded();
    }
    if (event is _CheckoutContinue) {
      if (!_hasValidSelection) {
        return _loaded(
          actionFailure: const Failure.unknown('Select an address'),
        );
      }
      if (_step == CheckoutStep.address) {
        _step = CheckoutStep.review;
      } else if (_step == CheckoutStep.review) {
        _step = CheckoutStep.payment;
      }
      return _loaded();
    }
    if (event is _CheckoutStepChange) {
      if (event.step != CheckoutStep.address && !_hasValidSelection) {
        return _loaded(
          actionFailure: const Failure.unknown('Select an address'),
        );
      }
      if (_isPlacingOrder) return _loaded();
      _step = event.step;
      return _loaded();
    }
    if (event is _CheckoutActionCleared) {
      return _loaded();
    }
    if (event is _PayStarted) {
      _isPlacingOrder = true;
      _paymentFailure = null;
      return _loaded();
    }
    if (event is _PayFinished) {
      return switch (event.outcome) {
        PlaceOrderSuccess(:final order) => _onPaySuccess(order),
        PlaceOrderFailure(:final failure, :final paymentId) =>
          _onPayFailure(failure, paymentId),
      };
    }
    if (event is _PayFailureCleared) {
      _paymentFailure = null;
      return _loaded();
    }
    return state;
  }

  CheckoutState _onPaySuccess(Order order) {
    _isPlacingOrder = true;
    _placedOrderId = order.id;
    _paymentFailure = null;
    _paymentId = null;
    return _loaded();
  }

  CheckoutState _onPayFailure(Failure failure, String? paymentId) {
    _isPlacingOrder = false;
    _placedOrderId = null;
    _paymentFailure = failure;
    if (paymentId != null && paymentId.isNotEmpty) {
      _paymentId = paymentId;
    }
    return _loaded();
  }

  bool get _hasValidSelection =>
      _selectedId != null &&
      _addresses.any((address) => address.id == _selectedId);

  CheckoutState _afterData() {
    final fatal = _fatal;
    if (fatal != null) return CheckoutState.error(fatal);
    if (!_addressesReady || !_configReady) {
      return const CheckoutState.loading();
    }
    return _loaded();
  }

  Stream<Object> _checkoutEvents() {
    return Stream<Object>.multi((listener) {
      final addressSub = addressRepository.watchAddresses().listen(
        (result) => listener.add(_ResultAddresses(result)),
        onError: listener.addError,
      );
      final configSub = checkoutConfigRepository.watchConfig().listen(
        (result) => listener.add(_ResultConfig(result)),
        onError: listener.addError,
      );
      final onlineSub = connectivityObserver.watchOnline().listen(
        (isOnline) => listener.add(_OnlineChanged(isOnline)),
        onError: listener.addError,
      );
      final feedSub = _feedback.stream.listen(listener.add);
      listener
        ..onPause = () {
          addressSub.pause();
          configSub.pause();
          onlineSub.pause();
          feedSub.pause();
        }
        ..onResume = () {
          addressSub.resume();
          configSub.resume();
          onlineSub.resume();
          feedSub.resume();
        }
        ..onCancel = () {
          unawaited(addressSub.cancel());
          unawaited(configSub.cancel());
          unawaited(onlineSub.cancel());
          unawaited(feedSub.cancel());
        };
    });
  }

  void _onAddressSelected(
    CheckoutAddressSelected event,
    Emitter<CheckoutState> _,
  ) {
    if (!_feedback.isClosed) {
      _feedback.add(_CheckoutSelected(event.id));
    }
  }

  void _onContinueRequested(
    CheckoutContinueRequested event,
    Emitter<CheckoutState> _,
  ) {
    if (!_feedback.isClosed) {
      _feedback.add(const _CheckoutContinue());
    }
  }

  void _onStepRequested(CheckoutStepRequested event, Emitter<CheckoutState> _) {
    if (!_feedback.isClosed) {
      _feedback.add(_CheckoutStepChange(event.step));
    }
  }

  void _onActionFailureCleared(
    CheckoutActionFailureCleared event,
    Emitter<CheckoutState> _,
  ) {
    if (!_feedback.isClosed) {
      _feedback.add(const _CheckoutActionCleared());
    }
  }

  Future<void> _onPayRequested(
    CheckoutPayRequested event,
    Emitter<CheckoutState> _,
  ) async {
    if (_isPlacingOrder || _placedOrderId != null || _feedback.isClosed) {
      return;
    }
    if (_step != CheckoutStep.payment || !_hasValidSelection) {
      _feedback.add(
        const _PayFinished(
          PlaceOrderFailure(Failure.unknown('Select an address')),
        ),
      );
      return;
    }
    if (!_isOnline) {
      _feedback.add(
        const _PayFinished(
          PlaceOrderFailure(
            Failure.network("You're offline. Connect to complete your order."),
          ),
        ),
      );
      return;
    }
    Address? address;
    for (final item in _addresses) {
      if (item.id == _selectedId) {
        address = item;
        break;
      }
    }
    final config = _config;
    if (address == null || config == null) {
      _feedback.add(
        const _PayFinished(
          PlaceOrderFailure(Failure.unknown('Select an address')),
        ),
      );
      return;
    }

    _feedback.add(const _PayStarted());
    final outcome = await placeOrderUseCase.execute(
      address: address,
      config: config,
      paymentId: _paymentId,
    );
    if (_feedback.isClosed) return;
    _feedback.add(_PayFinished(outcome));
  }

  void _onPayFailureCleared(
    CheckoutPayFailureCleared event,
    Emitter<CheckoutState> _,
  ) {
    if (!_feedback.isClosed) {
      _feedback.add(const _PayFailureCleared());
    }
  }

  CheckoutState _loaded({Failure? actionFailure}) {
    final config = _config;
    if (config == null) return const CheckoutState.loading();
    return CheckoutState.loaded(
      addresses: _addresses,
      config: config,
      selectedId: _selectedId,
      step: _step,
      actionFailure: actionFailure,
      isOnline: _isOnline,
      isPlacingOrder: _isPlacingOrder,
      placedOrderId: _placedOrderId,
      paymentFailure: _paymentFailure,
    );
  }

  static String? _pickSelected(List<Address> addresses, String? previous) {
    if (previous != null && addresses.any((a) => a.id == previous)) {
      return previous;
    }
    for (final address in addresses) {
      if (address.isDefault) return address.id;
    }
    return addresses.isEmpty ? null : addresses.first.id;
  }
}

final class _ResultAddresses {
  const _ResultAddresses(this.result);

  final Result<List<Address>> result;
}

final class _ResultConfig {
  const _ResultConfig(this.result);

  final Result<CheckoutConfig> result;
}

final class _OnlineChanged {
  const _OnlineChanged(this.isOnline);

  final bool isOnline;
}

sealed class _CheckoutFeedback {
  const _CheckoutFeedback();
}

final class _CheckoutSelected extends _CheckoutFeedback {
  const _CheckoutSelected(this.id);

  final String id;
}

final class _CheckoutContinue extends _CheckoutFeedback {
  const _CheckoutContinue();
}

final class _CheckoutStepChange extends _CheckoutFeedback {
  const _CheckoutStepChange(this.step);

  final CheckoutStep step;
}

final class _CheckoutActionCleared extends _CheckoutFeedback {
  const _CheckoutActionCleared();
}

final class _PayStarted extends _CheckoutFeedback {
  const _PayStarted();
}

final class _PayFinished extends _CheckoutFeedback {
  const _PayFinished(this.outcome);

  final PlaceOrderOutcome outcome;
}

final class _PayFailureCleared extends _CheckoutFeedback {
  const _PayFailureCleared();
}
