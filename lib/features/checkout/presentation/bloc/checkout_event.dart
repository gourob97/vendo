part of 'checkout_bloc.dart';

@freezed
sealed class CheckoutEvent with _$CheckoutEvent {
  const factory CheckoutEvent.started() = CheckoutStarted;

  const factory CheckoutEvent.addressSelected(String id) =
      CheckoutAddressSelected;

  const factory CheckoutEvent.continueRequested() = CheckoutContinueRequested;

  const factory CheckoutEvent.stepRequested(CheckoutStep step) =
      CheckoutStepRequested;

  const factory CheckoutEvent.actionFailureCleared() =
      CheckoutActionFailureCleared;

  const factory CheckoutEvent.payRequested() = CheckoutPayRequested;

  const factory CheckoutEvent.payFailureCleared() = CheckoutPayFailureCleared;
}
