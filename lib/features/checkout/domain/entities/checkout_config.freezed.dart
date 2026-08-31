// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutConfig {

 int get shippingCents; int get taxBps; bool get taxAppliesToShipping;
/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<CheckoutConfig> get copyWith => _$CheckoutConfigCopyWithImpl<CheckoutConfig>(this as CheckoutConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutConfig&&(identical(other.shippingCents, shippingCents) || other.shippingCents == shippingCents)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.taxAppliesToShipping, taxAppliesToShipping) || other.taxAppliesToShipping == taxAppliesToShipping));
}


@override
int get hashCode => Object.hash(runtimeType,shippingCents,taxBps,taxAppliesToShipping);

@override
String toString() {
  return 'CheckoutConfig(shippingCents: $shippingCents, taxBps: $taxBps, taxAppliesToShipping: $taxAppliesToShipping)';
}


}

/// @nodoc
abstract mixin class $CheckoutConfigCopyWith<$Res>  {
  factory $CheckoutConfigCopyWith(CheckoutConfig value, $Res Function(CheckoutConfig) _then) = _$CheckoutConfigCopyWithImpl;
@useResult
$Res call({
 int shippingCents, int taxBps, bool taxAppliesToShipping
});




}
/// @nodoc
class _$CheckoutConfigCopyWithImpl<$Res>
    implements $CheckoutConfigCopyWith<$Res> {
  _$CheckoutConfigCopyWithImpl(this._self, this._then);

  final CheckoutConfig _self;
  final $Res Function(CheckoutConfig) _then;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shippingCents = null,Object? taxBps = null,Object? taxAppliesToShipping = null,}) {
  return _then(_self.copyWith(
shippingCents: null == shippingCents ? _self.shippingCents : shippingCents // ignore: cast_nullable_to_non_nullable
as int,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,taxAppliesToShipping: null == taxAppliesToShipping ? _self.taxAppliesToShipping : taxAppliesToShipping // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutConfig].
extension CheckoutConfigPatterns on CheckoutConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutConfig value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfig():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutConfig value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int shippingCents,  int taxBps,  bool taxAppliesToShipping)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that.shippingCents,_that.taxBps,_that.taxAppliesToShipping);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int shippingCents,  int taxBps,  bool taxAppliesToShipping)  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfig():
return $default(_that.shippingCents,_that.taxBps,_that.taxAppliesToShipping);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int shippingCents,  int taxBps,  bool taxAppliesToShipping)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that.shippingCents,_that.taxBps,_that.taxAppliesToShipping);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutConfig implements CheckoutConfig {
  const _CheckoutConfig({required this.shippingCents, required this.taxBps, this.taxAppliesToShipping = false});
  

@override final  int shippingCents;
@override final  int taxBps;
@override@JsonKey() final  bool taxAppliesToShipping;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutConfigCopyWith<_CheckoutConfig> get copyWith => __$CheckoutConfigCopyWithImpl<_CheckoutConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutConfig&&(identical(other.shippingCents, shippingCents) || other.shippingCents == shippingCents)&&(identical(other.taxBps, taxBps) || other.taxBps == taxBps)&&(identical(other.taxAppliesToShipping, taxAppliesToShipping) || other.taxAppliesToShipping == taxAppliesToShipping));
}


@override
int get hashCode => Object.hash(runtimeType,shippingCents,taxBps,taxAppliesToShipping);

@override
String toString() {
  return 'CheckoutConfig(shippingCents: $shippingCents, taxBps: $taxBps, taxAppliesToShipping: $taxAppliesToShipping)';
}


}

/// @nodoc
abstract mixin class _$CheckoutConfigCopyWith<$Res> implements $CheckoutConfigCopyWith<$Res> {
  factory _$CheckoutConfigCopyWith(_CheckoutConfig value, $Res Function(_CheckoutConfig) _then) = __$CheckoutConfigCopyWithImpl;
@override @useResult
$Res call({
 int shippingCents, int taxBps, bool taxAppliesToShipping
});




}
/// @nodoc
class __$CheckoutConfigCopyWithImpl<$Res>
    implements _$CheckoutConfigCopyWith<$Res> {
  __$CheckoutConfigCopyWithImpl(this._self, this._then);

  final _CheckoutConfig _self;
  final $Res Function(_CheckoutConfig) _then;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shippingCents = null,Object? taxBps = null,Object? taxAppliesToShipping = null,}) {
  return _then(_CheckoutConfig(
shippingCents: null == shippingCents ? _self.shippingCents : shippingCents // ignore: cast_nullable_to_non_nullable
as int,taxBps: null == taxBps ? _self.taxBps : taxBps // ignore: cast_nullable_to_non_nullable
as int,taxAppliesToShipping: null == taxAppliesToShipping ? _self.taxAppliesToShipping : taxAppliesToShipping // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
