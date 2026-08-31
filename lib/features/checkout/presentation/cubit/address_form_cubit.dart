import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/address.dart';
import '../../domain/repositories/address_repository.dart';

part 'address_form_cubit.freezed.dart';
part 'address_form_state.dart';

/// Route-scoped add/edit address form (7.2).
class AddressFormCubit extends Cubit<AddressFormState> {
  AddressFormCubit({
    required this.addressRepository,
    this.addressId,
    this.initialRecipientName,
  }) : super(const AddressFormState.loading());

  final AddressRepository addressRepository;
  final String? addressId;
  final String? initialRecipientName;

  bool get isEditing => addressId != null && addressId!.isNotEmpty;

  Future<void> load() async {
    if (!isEditing) {
      emit(
        AddressFormState.editing(
          _emptyDraft(recipientName: initialRecipientName ?? ''),
        ),
      );
      return;
    }

    emit(const AddressFormState.loading());
    final result = await addressRepository.getById(addressId!);
    if (isClosed) return;
    result.when(
      success: (address) => emit(AddressFormState.editing(address)),
      failure: (failure) => emit(AddressFormState.loadError(failure)),
    );
  }

  Future<void> save({
    required String label,
    required String recipientName,
    required String phone,
    required String line1,
    String? line2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    required bool isDefault,
  }) async {
    final current = this.state;
    if (current is! AddressFormEditing) return;

    final draft = Address(
      id: current.draft.id,
      label: label.trim().isEmpty ? AddressLabels.home : label.trim(),
      recipientName: recipientName.trim(),
      phone: phone.trim(),
      line1: line1.trim(),
      line2: _optionalLine(line2),
      city: city.trim(),
      state: state.trim(),
      postalCode: postalCode.trim(),
      country: country.trim().isEmpty
          ? AddressDefaults.country
          : country.trim(),
      isDefault: isDefault,
    );

    final fieldErrors = _validate(draft);
    if (fieldErrors.isNotEmpty) {
      emit(AddressFormState.editing(draft, fieldErrors: fieldErrors));
      return;
    }

    emit(AddressFormState.editing(draft, isSaving: true));
    final result = await addressRepository.save(draft);
    if (isClosed) return;
    result.when(
      success: (_) => emit(const AddressFormState.saved()),
      failure: (failure) =>
          emit(AddressFormState.editing(draft, error: failure)),
    );
  }

  static Address _emptyDraft({required String recipientName}) {
    return Address(id: '', recipientName: recipientName, isDefault: true);
  }

  static String? _optionalLine(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  static Map<String, String> _validate(Address draft) {
    final errors = <String, String>{};
    if (draft.recipientName.isEmpty) {
      errors['recipientName'] = 'Enter the recipient name';
    }
    if (_digitCount(draft.phone) < 10) {
      errors['phone'] = 'Enter a valid phone number';
    }
    if (draft.line1.isEmpty) {
      errors['line1'] = 'Enter the street address';
    }
    if (draft.city.isEmpty) {
      errors['city'] = 'Enter the city';
    }
    if (draft.state.isEmpty) {
      errors['state'] = 'Enter the district';
    }
    if (draft.postalCode.isEmpty) {
      errors['postalCode'] = 'Enter the postal code';
    }
    if (draft.country.isEmpty) {
      errors['country'] = 'Enter the country';
    }
    return errors;
  }

  static int _digitCount(String phone) {
    var count = 0;
    for (final code in phone.codeUnits) {
      if (code >= 48 && code <= 57) count++;
    }
    return count;
  }
}
