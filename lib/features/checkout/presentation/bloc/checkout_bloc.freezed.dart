// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent()';
}


}

/// @nodoc
class $CheckoutEventCopyWith<$Res>  {
$CheckoutEventCopyWith(CheckoutEvent _, $Res Function(CheckoutEvent) __);
}


/// Adds pattern-matching-related methods to [CheckoutEvent].
extension CheckoutEventPatterns on CheckoutEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CheckoutStarted value)?  started,TResult Function( CheckoutAddressSelected value)?  addressSelected,TResult Function( CheckoutContinueRequested value)?  continueRequested,TResult Function( CheckoutStepRequested value)?  stepRequested,TResult Function( CheckoutActionFailureCleared value)?  actionFailureCleared,TResult Function( CheckoutPayRequested value)?  payRequested,TResult Function( CheckoutPayFailureCleared value)?  payFailureCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CheckoutStarted() when started != null:
return started(_that);case CheckoutAddressSelected() when addressSelected != null:
return addressSelected(_that);case CheckoutContinueRequested() when continueRequested != null:
return continueRequested(_that);case CheckoutStepRequested() when stepRequested != null:
return stepRequested(_that);case CheckoutActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared(_that);case CheckoutPayRequested() when payRequested != null:
return payRequested(_that);case CheckoutPayFailureCleared() when payFailureCleared != null:
return payFailureCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CheckoutStarted value)  started,required TResult Function( CheckoutAddressSelected value)  addressSelected,required TResult Function( CheckoutContinueRequested value)  continueRequested,required TResult Function( CheckoutStepRequested value)  stepRequested,required TResult Function( CheckoutActionFailureCleared value)  actionFailureCleared,required TResult Function( CheckoutPayRequested value)  payRequested,required TResult Function( CheckoutPayFailureCleared value)  payFailureCleared,}){
final _that = this;
switch (_that) {
case CheckoutStarted():
return started(_that);case CheckoutAddressSelected():
return addressSelected(_that);case CheckoutContinueRequested():
return continueRequested(_that);case CheckoutStepRequested():
return stepRequested(_that);case CheckoutActionFailureCleared():
return actionFailureCleared(_that);case CheckoutPayRequested():
return payRequested(_that);case CheckoutPayFailureCleared():
return payFailureCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CheckoutStarted value)?  started,TResult? Function( CheckoutAddressSelected value)?  addressSelected,TResult? Function( CheckoutContinueRequested value)?  continueRequested,TResult? Function( CheckoutStepRequested value)?  stepRequested,TResult? Function( CheckoutActionFailureCleared value)?  actionFailureCleared,TResult? Function( CheckoutPayRequested value)?  payRequested,TResult? Function( CheckoutPayFailureCleared value)?  payFailureCleared,}){
final _that = this;
switch (_that) {
case CheckoutStarted() when started != null:
return started(_that);case CheckoutAddressSelected() when addressSelected != null:
return addressSelected(_that);case CheckoutContinueRequested() when continueRequested != null:
return continueRequested(_that);case CheckoutStepRequested() when stepRequested != null:
return stepRequested(_that);case CheckoutActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared(_that);case CheckoutPayRequested() when payRequested != null:
return payRequested(_that);case CheckoutPayFailureCleared() when payFailureCleared != null:
return payFailureCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String id)?  addressSelected,TResult Function()?  continueRequested,TResult Function( CheckoutStep step)?  stepRequested,TResult Function()?  actionFailureCleared,TResult Function()?  payRequested,TResult Function()?  payFailureCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CheckoutStarted() when started != null:
return started();case CheckoutAddressSelected() when addressSelected != null:
return addressSelected(_that.id);case CheckoutContinueRequested() when continueRequested != null:
return continueRequested();case CheckoutStepRequested() when stepRequested != null:
return stepRequested(_that.step);case CheckoutActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared();case CheckoutPayRequested() when payRequested != null:
return payRequested();case CheckoutPayFailureCleared() when payFailureCleared != null:
return payFailureCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String id)  addressSelected,required TResult Function()  continueRequested,required TResult Function( CheckoutStep step)  stepRequested,required TResult Function()  actionFailureCleared,required TResult Function()  payRequested,required TResult Function()  payFailureCleared,}) {final _that = this;
switch (_that) {
case CheckoutStarted():
return started();case CheckoutAddressSelected():
return addressSelected(_that.id);case CheckoutContinueRequested():
return continueRequested();case CheckoutStepRequested():
return stepRequested(_that.step);case CheckoutActionFailureCleared():
return actionFailureCleared();case CheckoutPayRequested():
return payRequested();case CheckoutPayFailureCleared():
return payFailureCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String id)?  addressSelected,TResult? Function()?  continueRequested,TResult? Function( CheckoutStep step)?  stepRequested,TResult? Function()?  actionFailureCleared,TResult? Function()?  payRequested,TResult? Function()?  payFailureCleared,}) {final _that = this;
switch (_that) {
case CheckoutStarted() when started != null:
return started();case CheckoutAddressSelected() when addressSelected != null:
return addressSelected(_that.id);case CheckoutContinueRequested() when continueRequested != null:
return continueRequested();case CheckoutStepRequested() when stepRequested != null:
return stepRequested(_that.step);case CheckoutActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared();case CheckoutPayRequested() when payRequested != null:
return payRequested();case CheckoutPayFailureCleared() when payFailureCleared != null:
return payFailureCleared();case _:
  return null;

}
}

}

/// @nodoc


class CheckoutStarted implements CheckoutEvent {
  const CheckoutStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.started()';
}


}




/// @nodoc


class CheckoutAddressSelected implements CheckoutEvent {
  const CheckoutAddressSelected(this.id);
  

 final  String id;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutAddressSelectedCopyWith<CheckoutAddressSelected> get copyWith => _$CheckoutAddressSelectedCopyWithImpl<CheckoutAddressSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutAddressSelected&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'CheckoutEvent.addressSelected(id: $id)';
}


}

/// @nodoc
abstract mixin class $CheckoutAddressSelectedCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutAddressSelectedCopyWith(CheckoutAddressSelected value, $Res Function(CheckoutAddressSelected) _then) = _$CheckoutAddressSelectedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$CheckoutAddressSelectedCopyWithImpl<$Res>
    implements $CheckoutAddressSelectedCopyWith<$Res> {
  _$CheckoutAddressSelectedCopyWithImpl(this._self, this._then);

  final CheckoutAddressSelected _self;
  final $Res Function(CheckoutAddressSelected) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(CheckoutAddressSelected(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CheckoutContinueRequested implements CheckoutEvent {
  const CheckoutContinueRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutContinueRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.continueRequested()';
}


}




/// @nodoc


class CheckoutStepRequested implements CheckoutEvent {
  const CheckoutStepRequested(this.step);
  

 final  CheckoutStep step;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStepRequestedCopyWith<CheckoutStepRequested> get copyWith => _$CheckoutStepRequestedCopyWithImpl<CheckoutStepRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutStepRequested&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString() {
  return 'CheckoutEvent.stepRequested(step: $step)';
}


}

/// @nodoc
abstract mixin class $CheckoutStepRequestedCopyWith<$Res> implements $CheckoutEventCopyWith<$Res> {
  factory $CheckoutStepRequestedCopyWith(CheckoutStepRequested value, $Res Function(CheckoutStepRequested) _then) = _$CheckoutStepRequestedCopyWithImpl;
@useResult
$Res call({
 CheckoutStep step
});




}
/// @nodoc
class _$CheckoutStepRequestedCopyWithImpl<$Res>
    implements $CheckoutStepRequestedCopyWith<$Res> {
  _$CheckoutStepRequestedCopyWithImpl(this._self, this._then);

  final CheckoutStepRequested _self;
  final $Res Function(CheckoutStepRequested) _then;

/// Create a copy of CheckoutEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? step = null,}) {
  return _then(CheckoutStepRequested(
null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as CheckoutStep,
  ));
}


}

/// @nodoc


class CheckoutActionFailureCleared implements CheckoutEvent {
  const CheckoutActionFailureCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutActionFailureCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.actionFailureCleared()';
}


}




/// @nodoc


class CheckoutPayRequested implements CheckoutEvent {
  const CheckoutPayRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutPayRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.payRequested()';
}


}




/// @nodoc


class CheckoutPayFailureCleared implements CheckoutEvent {
  const CheckoutPayFailureCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutPayFailureCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutEvent.payFailureCleared()';
}


}




/// @nodoc
mixin _$CheckoutState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutState()';
}


}

/// @nodoc
class $CheckoutStateCopyWith<$Res>  {
$CheckoutStateCopyWith(CheckoutState _, $Res Function(CheckoutState) __);
}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CheckoutLoading value)?  loading,TResult Function( CheckoutLoaded value)?  loaded,TResult Function( CheckoutError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CheckoutLoading() when loading != null:
return loading(_that);case CheckoutLoaded() when loaded != null:
return loaded(_that);case CheckoutError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CheckoutLoading value)  loading,required TResult Function( CheckoutLoaded value)  loaded,required TResult Function( CheckoutError value)  error,}){
final _that = this;
switch (_that) {
case CheckoutLoading():
return loading(_that);case CheckoutLoaded():
return loaded(_that);case CheckoutError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CheckoutLoading value)?  loading,TResult? Function( CheckoutLoaded value)?  loaded,TResult? Function( CheckoutError value)?  error,}){
final _that = this;
switch (_that) {
case CheckoutLoading() when loading != null:
return loading(_that);case CheckoutLoaded() when loaded != null:
return loaded(_that);case CheckoutError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Address> addresses,  CheckoutConfig config,  String? selectedId,  CheckoutStep step,  Failure? actionFailure,  bool isOnline,  bool isPlacingOrder,  String? placedOrderId,  Failure? paymentFailure)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CheckoutLoading() when loading != null:
return loading();case CheckoutLoaded() when loaded != null:
return loaded(_that.addresses,_that.config,_that.selectedId,_that.step,_that.actionFailure,_that.isOnline,_that.isPlacingOrder,_that.placedOrderId,_that.paymentFailure);case CheckoutError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Address> addresses,  CheckoutConfig config,  String? selectedId,  CheckoutStep step,  Failure? actionFailure,  bool isOnline,  bool isPlacingOrder,  String? placedOrderId,  Failure? paymentFailure)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case CheckoutLoading():
return loading();case CheckoutLoaded():
return loaded(_that.addresses,_that.config,_that.selectedId,_that.step,_that.actionFailure,_that.isOnline,_that.isPlacingOrder,_that.placedOrderId,_that.paymentFailure);case CheckoutError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Address> addresses,  CheckoutConfig config,  String? selectedId,  CheckoutStep step,  Failure? actionFailure,  bool isOnline,  bool isPlacingOrder,  String? placedOrderId,  Failure? paymentFailure)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case CheckoutLoading() when loading != null:
return loading();case CheckoutLoaded() when loaded != null:
return loaded(_that.addresses,_that.config,_that.selectedId,_that.step,_that.actionFailure,_that.isOnline,_that.isPlacingOrder,_that.placedOrderId,_that.paymentFailure);case CheckoutError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CheckoutLoading implements CheckoutState {
  const CheckoutLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutState.loading()';
}


}




/// @nodoc


class CheckoutLoaded implements CheckoutState {
  const CheckoutLoaded({required final  List<Address> addresses, required this.config, this.selectedId, this.step = CheckoutStep.address, this.actionFailure, this.isOnline = true, this.isPlacingOrder = false, this.placedOrderId, this.paymentFailure}): _addresses = addresses;
  

 final  List<Address> _addresses;
 List<Address> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

 final  CheckoutConfig config;
 final  String? selectedId;
@JsonKey() final  CheckoutStep step;
 final  Failure? actionFailure;
@JsonKey() final  bool isOnline;
@JsonKey() final  bool isPlacingOrder;
 final  String? placedOrderId;
 final  Failure? paymentFailure;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutLoadedCopyWith<CheckoutLoaded> get copyWith => _$CheckoutLoadedCopyWithImpl<CheckoutLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutLoaded&&const DeepCollectionEquality().equals(other._addresses, _addresses)&&(identical(other.config, config) || other.config == config)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId)&&(identical(other.step, step) || other.step == step)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isPlacingOrder, isPlacingOrder) || other.isPlacingOrder == isPlacingOrder)&&(identical(other.placedOrderId, placedOrderId) || other.placedOrderId == placedOrderId)&&(identical(other.paymentFailure, paymentFailure) || other.paymentFailure == paymentFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_addresses),config,selectedId,step,actionFailure,isOnline,isPlacingOrder,placedOrderId,paymentFailure);

@override
String toString() {
  return 'CheckoutState.loaded(addresses: $addresses, config: $config, selectedId: $selectedId, step: $step, actionFailure: $actionFailure, isOnline: $isOnline, isPlacingOrder: $isPlacingOrder, placedOrderId: $placedOrderId, paymentFailure: $paymentFailure)';
}


}

/// @nodoc
abstract mixin class $CheckoutLoadedCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory $CheckoutLoadedCopyWith(CheckoutLoaded value, $Res Function(CheckoutLoaded) _then) = _$CheckoutLoadedCopyWithImpl;
@useResult
$Res call({
 List<Address> addresses, CheckoutConfig config, String? selectedId, CheckoutStep step, Failure? actionFailure, bool isOnline, bool isPlacingOrder, String? placedOrderId, Failure? paymentFailure
});


$CheckoutConfigCopyWith<$Res> get config;$FailureCopyWith<$Res>? get actionFailure;$FailureCopyWith<$Res>? get paymentFailure;

}
/// @nodoc
class _$CheckoutLoadedCopyWithImpl<$Res>
    implements $CheckoutLoadedCopyWith<$Res> {
  _$CheckoutLoadedCopyWithImpl(this._self, this._then);

  final CheckoutLoaded _self;
  final $Res Function(CheckoutLoaded) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? addresses = null,Object? config = null,Object? selectedId = freezed,Object? step = null,Object? actionFailure = freezed,Object? isOnline = null,Object? isPlacingOrder = null,Object? placedOrderId = freezed,Object? paymentFailure = freezed,}) {
  return _then(CheckoutLoaded(
addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CheckoutConfig,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as CheckoutStep,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isPlacingOrder: null == isPlacingOrder ? _self.isPlacingOrder : isPlacingOrder // ignore: cast_nullable_to_non_nullable
as bool,placedOrderId: freezed == placedOrderId ? _self.placedOrderId : placedOrderId // ignore: cast_nullable_to_non_nullable
as String?,paymentFailure: freezed == paymentFailure ? _self.paymentFailure : paymentFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<$Res> get config {
  
  return $CheckoutConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get paymentFailure {
    if (_self.paymentFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.paymentFailure!, (value) {
    return _then(_self.copyWith(paymentFailure: value));
  });
}
}

/// @nodoc


class CheckoutError implements CheckoutState {
  const CheckoutError(this.failure);
  

 final  Failure failure;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutErrorCopyWith<CheckoutError> get copyWith => _$CheckoutErrorCopyWithImpl<CheckoutError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'CheckoutState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CheckoutErrorCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory $CheckoutErrorCopyWith(CheckoutError value, $Res Function(CheckoutError) _then) = _$CheckoutErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CheckoutErrorCopyWithImpl<$Res>
    implements $CheckoutErrorCopyWith<$Res> {
  _$CheckoutErrorCopyWithImpl(this._self, this._then);

  final CheckoutError _self;
  final $Res Function(CheckoutError) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CheckoutError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
