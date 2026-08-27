// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forgot_password_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForgotPasswordState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgotPasswordState()';
}


}

/// @nodoc
class $ForgotPasswordStateCopyWith<$Res>  {
$ForgotPasswordStateCopyWith(ForgotPasswordState _, $Res Function(ForgotPasswordState) __);
}


/// Adds pattern-matching-related methods to [ForgotPasswordState].
extension ForgotPasswordStatePatterns on ForgotPasswordState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ForgotPasswordIdle value)?  idle,TResult Function( ForgotPasswordSubmitting value)?  submitting,TResult Function( ForgotPasswordSent value)?  sent,TResult Function( ForgotPasswordError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ForgotPasswordIdle() when idle != null:
return idle(_that);case ForgotPasswordSubmitting() when submitting != null:
return submitting(_that);case ForgotPasswordSent() when sent != null:
return sent(_that);case ForgotPasswordError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ForgotPasswordIdle value)  idle,required TResult Function( ForgotPasswordSubmitting value)  submitting,required TResult Function( ForgotPasswordSent value)  sent,required TResult Function( ForgotPasswordError value)  error,}){
final _that = this;
switch (_that) {
case ForgotPasswordIdle():
return idle(_that);case ForgotPasswordSubmitting():
return submitting(_that);case ForgotPasswordSent():
return sent(_that);case ForgotPasswordError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ForgotPasswordIdle value)?  idle,TResult? Function( ForgotPasswordSubmitting value)?  submitting,TResult? Function( ForgotPasswordSent value)?  sent,TResult? Function( ForgotPasswordError value)?  error,}){
final _that = this;
switch (_that) {
case ForgotPasswordIdle() when idle != null:
return idle(_that);case ForgotPasswordSubmitting() when submitting != null:
return submitting(_that);case ForgotPasswordSent() when sent != null:
return sent(_that);case ForgotPasswordError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  submitting,TResult Function( String maskedEmail)?  sent,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ForgotPasswordIdle() when idle != null:
return idle();case ForgotPasswordSubmitting() when submitting != null:
return submitting();case ForgotPasswordSent() when sent != null:
return sent(_that.maskedEmail);case ForgotPasswordError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  submitting,required TResult Function( String maskedEmail)  sent,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case ForgotPasswordIdle():
return idle();case ForgotPasswordSubmitting():
return submitting();case ForgotPasswordSent():
return sent(_that.maskedEmail);case ForgotPasswordError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  submitting,TResult? Function( String maskedEmail)?  sent,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case ForgotPasswordIdle() when idle != null:
return idle();case ForgotPasswordSubmitting() when submitting != null:
return submitting();case ForgotPasswordSent() when sent != null:
return sent(_that.maskedEmail);case ForgotPasswordError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ForgotPasswordIdle implements ForgotPasswordState {
  const ForgotPasswordIdle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgotPasswordState.idle()';
}


}




/// @nodoc


class ForgotPasswordSubmitting implements ForgotPasswordState {
  const ForgotPasswordSubmitting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordSubmitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgotPasswordState.submitting()';
}


}




/// @nodoc


class ForgotPasswordSent implements ForgotPasswordState {
  const ForgotPasswordSent(this.maskedEmail);
  

 final  String maskedEmail;

/// Create a copy of ForgotPasswordState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordSentCopyWith<ForgotPasswordSent> get copyWith => _$ForgotPasswordSentCopyWithImpl<ForgotPasswordSent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordSent&&(identical(other.maskedEmail, maskedEmail) || other.maskedEmail == maskedEmail));
}


@override
int get hashCode => Object.hash(runtimeType,maskedEmail);

@override
String toString() {
  return 'ForgotPasswordState.sent(maskedEmail: $maskedEmail)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordSentCopyWith<$Res> implements $ForgotPasswordStateCopyWith<$Res> {
  factory $ForgotPasswordSentCopyWith(ForgotPasswordSent value, $Res Function(ForgotPasswordSent) _then) = _$ForgotPasswordSentCopyWithImpl;
@useResult
$Res call({
 String maskedEmail
});




}
/// @nodoc
class _$ForgotPasswordSentCopyWithImpl<$Res>
    implements $ForgotPasswordSentCopyWith<$Res> {
  _$ForgotPasswordSentCopyWithImpl(this._self, this._then);

  final ForgotPasswordSent _self;
  final $Res Function(ForgotPasswordSent) _then;

/// Create a copy of ForgotPasswordState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maskedEmail = null,}) {
  return _then(ForgotPasswordSent(
null == maskedEmail ? _self.maskedEmail : maskedEmail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ForgotPasswordError implements ForgotPasswordState {
  const ForgotPasswordError(this.failure);
  

 final  Failure failure;

/// Create a copy of ForgotPasswordState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordErrorCopyWith<ForgotPasswordError> get copyWith => _$ForgotPasswordErrorCopyWithImpl<ForgotPasswordError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'ForgotPasswordState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordErrorCopyWith<$Res> implements $ForgotPasswordStateCopyWith<$Res> {
  factory $ForgotPasswordErrorCopyWith(ForgotPasswordError value, $Res Function(ForgotPasswordError) _then) = _$ForgotPasswordErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ForgotPasswordErrorCopyWithImpl<$Res>
    implements $ForgotPasswordErrorCopyWith<$Res> {
  _$ForgotPasswordErrorCopyWithImpl(this._self, this._then);

  final ForgotPasswordError _self;
  final $Res Function(ForgotPasswordError) _then;

/// Create a copy of ForgotPasswordState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ForgotPasswordError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ForgotPasswordState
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
