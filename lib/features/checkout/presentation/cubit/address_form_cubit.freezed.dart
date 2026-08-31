// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddressFormState()';
}


}

/// @nodoc
class $AddressFormStateCopyWith<$Res>  {
$AddressFormStateCopyWith(AddressFormState _, $Res Function(AddressFormState) __);
}


/// Adds pattern-matching-related methods to [AddressFormState].
extension AddressFormStatePatterns on AddressFormState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddressFormLoading value)?  loading,TResult Function( AddressFormEditing value)?  editing,TResult Function( AddressFormLoadError value)?  loadError,TResult Function( AddressFormSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddressFormLoading() when loading != null:
return loading(_that);case AddressFormEditing() when editing != null:
return editing(_that);case AddressFormLoadError() when loadError != null:
return loadError(_that);case AddressFormSaved() when saved != null:
return saved(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddressFormLoading value)  loading,required TResult Function( AddressFormEditing value)  editing,required TResult Function( AddressFormLoadError value)  loadError,required TResult Function( AddressFormSaved value)  saved,}){
final _that = this;
switch (_that) {
case AddressFormLoading():
return loading(_that);case AddressFormEditing():
return editing(_that);case AddressFormLoadError():
return loadError(_that);case AddressFormSaved():
return saved(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddressFormLoading value)?  loading,TResult? Function( AddressFormEditing value)?  editing,TResult? Function( AddressFormLoadError value)?  loadError,TResult? Function( AddressFormSaved value)?  saved,}){
final _that = this;
switch (_that) {
case AddressFormLoading() when loading != null:
return loading(_that);case AddressFormEditing() when editing != null:
return editing(_that);case AddressFormLoadError() when loadError != null:
return loadError(_that);case AddressFormSaved() when saved != null:
return saved(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Address draft,  Map<String, String> fieldErrors,  bool isSaving,  Failure? error)?  editing,TResult Function( Failure failure)?  loadError,TResult Function()?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddressFormLoading() when loading != null:
return loading();case AddressFormEditing() when editing != null:
return editing(_that.draft,_that.fieldErrors,_that.isSaving,_that.error);case AddressFormLoadError() when loadError != null:
return loadError(_that.failure);case AddressFormSaved() when saved != null:
return saved();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Address draft,  Map<String, String> fieldErrors,  bool isSaving,  Failure? error)  editing,required TResult Function( Failure failure)  loadError,required TResult Function()  saved,}) {final _that = this;
switch (_that) {
case AddressFormLoading():
return loading();case AddressFormEditing():
return editing(_that.draft,_that.fieldErrors,_that.isSaving,_that.error);case AddressFormLoadError():
return loadError(_that.failure);case AddressFormSaved():
return saved();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Address draft,  Map<String, String> fieldErrors,  bool isSaving,  Failure? error)?  editing,TResult? Function( Failure failure)?  loadError,TResult? Function()?  saved,}) {final _that = this;
switch (_that) {
case AddressFormLoading() when loading != null:
return loading();case AddressFormEditing() when editing != null:
return editing(_that.draft,_that.fieldErrors,_that.isSaving,_that.error);case AddressFormLoadError() when loadError != null:
return loadError(_that.failure);case AddressFormSaved() when saved != null:
return saved();case _:
  return null;

}
}

}

/// @nodoc


class AddressFormLoading implements AddressFormState {
  const AddressFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddressFormState.loading()';
}


}




/// @nodoc


class AddressFormEditing implements AddressFormState {
  const AddressFormEditing(this.draft, {final  Map<String, String> fieldErrors = const {}, this.isSaving = false, this.error}): _fieldErrors = fieldErrors;
  

 final  Address draft;
 final  Map<String, String> _fieldErrors;
@JsonKey() Map<String, String> get fieldErrors {
  if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldErrors);
}

@JsonKey() final  bool isSaving;
 final  Failure? error;

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressFormEditingCopyWith<AddressFormEditing> get copyWith => _$AddressFormEditingCopyWithImpl<AddressFormEditing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressFormEditing&&(identical(other.draft, draft) || other.draft == draft)&&const DeepCollectionEquality().equals(other._fieldErrors, _fieldErrors)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,draft,const DeepCollectionEquality().hash(_fieldErrors),isSaving,error);

@override
String toString() {
  return 'AddressFormState.editing(draft: $draft, fieldErrors: $fieldErrors, isSaving: $isSaving, error: $error)';
}


}

/// @nodoc
abstract mixin class $AddressFormEditingCopyWith<$Res> implements $AddressFormStateCopyWith<$Res> {
  factory $AddressFormEditingCopyWith(AddressFormEditing value, $Res Function(AddressFormEditing) _then) = _$AddressFormEditingCopyWithImpl;
@useResult
$Res call({
 Address draft, Map<String, String> fieldErrors, bool isSaving, Failure? error
});


$AddressCopyWith<$Res> get draft;$FailureCopyWith<$Res>? get error;

}
/// @nodoc
class _$AddressFormEditingCopyWithImpl<$Res>
    implements $AddressFormEditingCopyWith<$Res> {
  _$AddressFormEditingCopyWithImpl(this._self, this._then);

  final AddressFormEditing _self;
  final $Res Function(AddressFormEditing) _then;

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? fieldErrors = null,Object? isSaving = null,Object? error = freezed,}) {
  return _then(AddressFormEditing(
null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as Address,fieldErrors: null == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get draft {
  
  return $AddressCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

/// @nodoc


class AddressFormLoadError implements AddressFormState {
  const AddressFormLoadError(this.failure);
  

 final  Failure failure;

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressFormLoadErrorCopyWith<AddressFormLoadError> get copyWith => _$AddressFormLoadErrorCopyWithImpl<AddressFormLoadError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressFormLoadError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'AddressFormState.loadError(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AddressFormLoadErrorCopyWith<$Res> implements $AddressFormStateCopyWith<$Res> {
  factory $AddressFormLoadErrorCopyWith(AddressFormLoadError value, $Res Function(AddressFormLoadError) _then) = _$AddressFormLoadErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AddressFormLoadErrorCopyWithImpl<$Res>
    implements $AddressFormLoadErrorCopyWith<$Res> {
  _$AddressFormLoadErrorCopyWithImpl(this._self, this._then);

  final AddressFormLoadError _self;
  final $Res Function(AddressFormLoadError) _then;

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AddressFormLoadError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AddressFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class AddressFormSaved implements AddressFormState {
  const AddressFormSaved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressFormSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddressFormState.saved()';
}


}




// dart format on
