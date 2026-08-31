part of 'address_form_cubit.dart';

@freezed
sealed class AddressFormState with _$AddressFormState {
  const factory AddressFormState.loading() = AddressFormLoading;

  const factory AddressFormState.editing(
    Address draft, {
    @Default({}) Map<String, String> fieldErrors,
    @Default(false) bool isSaving,
    Failure? error,
  }) = AddressFormEditing;

  const factory AddressFormState.loadError(Failure failure) =
      AddressFormLoadError;

  const factory AddressFormState.saved() = AddressFormSaved;
}
