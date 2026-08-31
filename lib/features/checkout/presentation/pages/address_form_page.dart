import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../shared/theme/app_spacing.dart';
import '../../../../shared/widgets/app_buttons.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../../../../shared/widgets/app_loading_skeleton.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../domain/entities/address.dart';
import '../cubit/address_form_cubit.dart';

/// Add / edit address during checkout (7.2).
class AddressFormPage extends StatelessWidget {
  const AddressFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddressFormCubit, AddressFormState>(
      listenWhen: (previous, current) {
        if (current is AddressFormSaved) return true;
        if (current is AddressFormEditing) {
          final prev = previous is AddressFormEditing ? previous : null;
          return current.error != null && current.error != prev?.error;
        }
        return false;
      },
      listener: (context, state) {
        if (state is AddressFormSaved) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRoutes.checkout);
          }
          return;
        }
        if (state is AddressFormEditing && state.error != null) {
          AppSnackBar.error(context, message: state.error!.message);
        }
      },
      builder: (context, state) {
        final cubit = context.read<AddressFormCubit>();
        final title = cubit.isEditing ? 'Edit Address' : 'Add Address';

        return Scaffold(
          appBar: AppBar(
            title: Text(title),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.checkout);
                }
              },
            ),
          ),
          body: state.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.marginMobile),
              child: Column(
                children: [
                  AppBlockSkeleton(height: 56),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 56),
                  SizedBox(height: AppSpacing.stackMd),
                  AppBlockSkeleton(height: 56),
                ],
              ),
            ),
            editing: (draft, fieldErrors, isSaving, _) => _AddressFormBody(
              key: ValueKey('form-${draft.id}'),
              draft: draft,
              fieldErrors: fieldErrors,
              isSaving: isSaving,
            ),
            loadError: (failure) =>
                AppErrorView(message: failure.message, onRetry: cubit.load),
            saved: () => const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}

class _AddressFormBody extends StatefulWidget {
  const _AddressFormBody({
    super.key,
    required this.draft,
    required this.fieldErrors,
    required this.isSaving,
  });

  final Address draft;
  final Map<String, String> fieldErrors;
  final bool isSaving;

  @override
  State<_AddressFormBody> createState() => _AddressFormBodyState();
}

class _AddressFormBodyState extends State<_AddressFormBody> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _line1Controller;
  late final TextEditingController _line2Controller;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;
  late final TextEditingController _postalController;
  late final TextEditingController _countryController;
  late String _label;
  late bool _isDefault;

  @override
  void initState() {
    super.initState();
    final draft = widget.draft;
    _nameController = TextEditingController(text: draft.recipientName);
    _phoneController = TextEditingController(text: draft.phone);
    _line1Controller = TextEditingController(text: draft.line1);
    _line2Controller = TextEditingController(text: draft.line2 ?? '');
    _cityController = TextEditingController(text: draft.city);
    _stateController = TextEditingController(text: draft.state);
    _postalController = TextEditingController(text: draft.postalCode);
    _countryController = TextEditingController(text: draft.country);
    _label = draft.label;
    _isDefault = draft.isDefault;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _line1Controller.dispose();
    _line2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AddressFormCubit>().save(
      label: _label,
      recipientName: _nameController.text,
      phone: _phoneController.text,
      line1: _line1Controller.text,
      line2: _line2Controller.text,
      city: _cityController.text,
      state: _stateController.text,
      postalCode: _postalController.text,
      country: _countryController.text,
      isDefault: _isDefault,
    );
  }

  @override
  Widget build(BuildContext context) {
    final errors = widget.fieldErrors;
    final saving = widget.isSaving;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            children: [
              Text('Label', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSpacing.stackSm),
              Wrap(
                spacing: AppSpacing.stackSm,
                children: [
                  for (final label in AddressLabels.all)
                    ChoiceChip(
                      label: Text(label),
                      selected: _label == label,
                      onSelected: saving
                          ? null
                          : (selected) {
                              if (!selected) return;
                              setState(() => _label = label);
                            },
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.stackLg),
              TextField(
                controller: _nameController,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                decoration: InputDecoration(
                  labelText: 'Full name',
                  hintText: 'Recipient name',
                  errorText: errors['recipientName'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _phoneController,
                enabled: !saving,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.telephoneNumber],
                decoration: InputDecoration(
                  labelText: 'Phone',
                  hintText: '01XXXXXXXXX',
                  errorText: errors['phone'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _line1Controller,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.streetAddressLine1],
                decoration: InputDecoration(
                  labelText: 'Street address',
                  hintText: 'House 12, Road 5, Banani',
                  errorText: errors['line1'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _line2Controller,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.streetAddressLine2],
                decoration: const InputDecoration(
                  labelText: 'Apt / suite (optional)',
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _cityController,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.addressCity],
                decoration: InputDecoration(
                  labelText: 'City',
                  hintText: 'Dhaka',
                  errorText: errors['city'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _stateController,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'District',
                  hintText: 'Dhaka',
                  errorText: errors['state'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _postalController,
                enabled: !saving,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.postalCode],
                decoration: InputDecoration(
                  labelText: 'Postal code',
                  hintText: '1205',
                  errorText: errors['postalCode'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              TextField(
                controller: _countryController,
                enabled: !saving,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.countryName],
                onSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: 'Country',
                  hintText: AddressDefaults.country,
                  errorText: errors['country'],
                ),
              ),
              const SizedBox(height: AppSpacing.stackMd),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Set as default'),
                value: _isDefault,
                onChanged: saving
                    ? null
                    : (value) => setState(() => _isDefault = value),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.marginMobile,
              AppSpacing.stackSm,
              AppSpacing.marginMobile,
              AppSpacing.stackSm,
            ),
            child: SizedBox(
              height: AppSpacing.minTouchTarget,
              width: double.infinity,
              child: AppPrimaryButton(
                label: 'Save',
                isLoading: saving,
                onPressed: saving ? null : _submit,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
