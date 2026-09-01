// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_confirmation_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderConfirmationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderConfirmationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderConfirmationState()';
}


}

/// @nodoc
class $OrderConfirmationStateCopyWith<$Res>  {
$OrderConfirmationStateCopyWith(OrderConfirmationState _, $Res Function(OrderConfirmationState) __);
}


/// Adds pattern-matching-related methods to [OrderConfirmationState].
extension OrderConfirmationStatePatterns on OrderConfirmationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderConfirmationLoading value)?  loading,TResult Function( OrderConfirmationLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderConfirmationLoading() when loading != null:
return loading(_that);case OrderConfirmationLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderConfirmationLoading value)  loading,required TResult Function( OrderConfirmationLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case OrderConfirmationLoading():
return loading(_that);case OrderConfirmationLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderConfirmationLoading value)?  loading,TResult? Function( OrderConfirmationLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case OrderConfirmationLoading() when loading != null:
return loading(_that);case OrderConfirmationLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String orderId,  Order? order,  Failure? loadFailure)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderConfirmationLoading() when loading != null:
return loading();case OrderConfirmationLoaded() when loaded != null:
return loaded(_that.orderId,_that.order,_that.loadFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String orderId,  Order? order,  Failure? loadFailure)  loaded,}) {final _that = this;
switch (_that) {
case OrderConfirmationLoading():
return loading();case OrderConfirmationLoaded():
return loaded(_that.orderId,_that.order,_that.loadFailure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String orderId,  Order? order,  Failure? loadFailure)?  loaded,}) {final _that = this;
switch (_that) {
case OrderConfirmationLoading() when loading != null:
return loading();case OrderConfirmationLoaded() when loaded != null:
return loaded(_that.orderId,_that.order,_that.loadFailure);case _:
  return null;

}
}

}

/// @nodoc


class OrderConfirmationLoading implements OrderConfirmationState {
  const OrderConfirmationLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderConfirmationLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderConfirmationState.loading()';
}


}




/// @nodoc


class OrderConfirmationLoaded implements OrderConfirmationState {
  const OrderConfirmationLoaded({required this.orderId, this.order, this.loadFailure});
  

 final  String orderId;
 final  Order? order;
 final  Failure? loadFailure;

/// Create a copy of OrderConfirmationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderConfirmationLoadedCopyWith<OrderConfirmationLoaded> get copyWith => _$OrderConfirmationLoadedCopyWithImpl<OrderConfirmationLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderConfirmationLoaded&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.order, order) || other.order == order)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,order,loadFailure);

@override
String toString() {
  return 'OrderConfirmationState.loaded(orderId: $orderId, order: $order, loadFailure: $loadFailure)';
}


}

/// @nodoc
abstract mixin class $OrderConfirmationLoadedCopyWith<$Res> implements $OrderConfirmationStateCopyWith<$Res> {
  factory $OrderConfirmationLoadedCopyWith(OrderConfirmationLoaded value, $Res Function(OrderConfirmationLoaded) _then) = _$OrderConfirmationLoadedCopyWithImpl;
@useResult
$Res call({
 String orderId, Order? order, Failure? loadFailure
});


$OrderCopyWith<$Res>? get order;$FailureCopyWith<$Res>? get loadFailure;

}
/// @nodoc
class _$OrderConfirmationLoadedCopyWithImpl<$Res>
    implements $OrderConfirmationLoadedCopyWith<$Res> {
  _$OrderConfirmationLoadedCopyWithImpl(this._self, this._then);

  final OrderConfirmationLoaded _self;
  final $Res Function(OrderConfirmationLoaded) _then;

/// Create a copy of OrderConfirmationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? order = freezed,Object? loadFailure = freezed,}) {
  return _then(OrderConfirmationLoaded(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of OrderConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of OrderConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get loadFailure {
    if (_self.loadFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.loadFailure!, (value) {
    return _then(_self.copyWith(loadFailure: value));
  });
}
}

// dart format on
