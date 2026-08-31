// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent()';
}


}

/// @nodoc
class $CartEventCopyWith<$Res>  {
$CartEventCopyWith(CartEvent _, $Res Function(CartEvent) __);
}


/// Adds pattern-matching-related methods to [CartEvent].
extension CartEventPatterns on CartEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CartStarted value)?  started,TResult Function( CartItemAdded value)?  itemAdded,TResult Function( CartQuantityChanged value)?  quantityChanged,TResult Function( CartItemRemoved value)?  itemRemoved,TResult Function( CartUndoRemoveRequested value)?  undoRemoveRequested,TResult Function( CartActionFailureCleared value)?  actionFailureCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CartStarted() when started != null:
return started(_that);case CartItemAdded() when itemAdded != null:
return itemAdded(_that);case CartQuantityChanged() when quantityChanged != null:
return quantityChanged(_that);case CartItemRemoved() when itemRemoved != null:
return itemRemoved(_that);case CartUndoRemoveRequested() when undoRemoveRequested != null:
return undoRemoveRequested(_that);case CartActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CartStarted value)  started,required TResult Function( CartItemAdded value)  itemAdded,required TResult Function( CartQuantityChanged value)  quantityChanged,required TResult Function( CartItemRemoved value)  itemRemoved,required TResult Function( CartUndoRemoveRequested value)  undoRemoveRequested,required TResult Function( CartActionFailureCleared value)  actionFailureCleared,}){
final _that = this;
switch (_that) {
case CartStarted():
return started(_that);case CartItemAdded():
return itemAdded(_that);case CartQuantityChanged():
return quantityChanged(_that);case CartItemRemoved():
return itemRemoved(_that);case CartUndoRemoveRequested():
return undoRemoveRequested(_that);case CartActionFailureCleared():
return actionFailureCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CartStarted value)?  started,TResult? Function( CartItemAdded value)?  itemAdded,TResult? Function( CartQuantityChanged value)?  quantityChanged,TResult? Function( CartItemRemoved value)?  itemRemoved,TResult? Function( CartUndoRemoveRequested value)?  undoRemoveRequested,TResult? Function( CartActionFailureCleared value)?  actionFailureCleared,}){
final _that = this;
switch (_that) {
case CartStarted() when started != null:
return started(_that);case CartItemAdded() when itemAdded != null:
return itemAdded(_that);case CartQuantityChanged() when quantityChanged != null:
return quantityChanged(_that);case CartItemRemoved() when itemRemoved != null:
return itemRemoved(_that);case CartUndoRemoveRequested() when undoRemoveRequested != null:
return undoRemoveRequested(_that);case CartActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( CartItem item)?  itemAdded,TResult Function( String lineId,  int quantity)?  quantityChanged,TResult Function( String lineId)?  itemRemoved,TResult Function()?  undoRemoveRequested,TResult Function()?  actionFailureCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CartStarted() when started != null:
return started();case CartItemAdded() when itemAdded != null:
return itemAdded(_that.item);case CartQuantityChanged() when quantityChanged != null:
return quantityChanged(_that.lineId,_that.quantity);case CartItemRemoved() when itemRemoved != null:
return itemRemoved(_that.lineId);case CartUndoRemoveRequested() when undoRemoveRequested != null:
return undoRemoveRequested();case CartActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( CartItem item)  itemAdded,required TResult Function( String lineId,  int quantity)  quantityChanged,required TResult Function( String lineId)  itemRemoved,required TResult Function()  undoRemoveRequested,required TResult Function()  actionFailureCleared,}) {final _that = this;
switch (_that) {
case CartStarted():
return started();case CartItemAdded():
return itemAdded(_that.item);case CartQuantityChanged():
return quantityChanged(_that.lineId,_that.quantity);case CartItemRemoved():
return itemRemoved(_that.lineId);case CartUndoRemoveRequested():
return undoRemoveRequested();case CartActionFailureCleared():
return actionFailureCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( CartItem item)?  itemAdded,TResult? Function( String lineId,  int quantity)?  quantityChanged,TResult? Function( String lineId)?  itemRemoved,TResult? Function()?  undoRemoveRequested,TResult? Function()?  actionFailureCleared,}) {final _that = this;
switch (_that) {
case CartStarted() when started != null:
return started();case CartItemAdded() when itemAdded != null:
return itemAdded(_that.item);case CartQuantityChanged() when quantityChanged != null:
return quantityChanged(_that.lineId,_that.quantity);case CartItemRemoved() when itemRemoved != null:
return itemRemoved(_that.lineId);case CartUndoRemoveRequested() when undoRemoveRequested != null:
return undoRemoveRequested();case CartActionFailureCleared() when actionFailureCleared != null:
return actionFailureCleared();case _:
  return null;

}
}

}

/// @nodoc


class CartStarted implements CartEvent {
  const CartStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.started()';
}


}




/// @nodoc


class CartItemAdded implements CartEvent {
  const CartItemAdded(this.item);
  

 final  CartItem item;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemAddedCopyWith<CartItemAdded> get copyWith => _$CartItemAddedCopyWithImpl<CartItemAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItemAdded&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode => Object.hash(runtimeType,item);

@override
String toString() {
  return 'CartEvent.itemAdded(item: $item)';
}


}

/// @nodoc
abstract mixin class $CartItemAddedCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartItemAddedCopyWith(CartItemAdded value, $Res Function(CartItemAdded) _then) = _$CartItemAddedCopyWithImpl;
@useResult
$Res call({
 CartItem item
});


$CartItemCopyWith<$Res> get item;

}
/// @nodoc
class _$CartItemAddedCopyWithImpl<$Res>
    implements $CartItemAddedCopyWith<$Res> {
  _$CartItemAddedCopyWithImpl(this._self, this._then);

  final CartItemAdded _self;
  final $Res Function(CartItemAdded) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(CartItemAdded(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as CartItem,
  ));
}

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CartItemCopyWith<$Res> get item {
  
  return $CartItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class CartQuantityChanged implements CartEvent {
  const CartQuantityChanged({required this.lineId, required this.quantity});
  

 final  String lineId;
 final  int quantity;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartQuantityChangedCopyWith<CartQuantityChanged> get copyWith => _$CartQuantityChangedCopyWithImpl<CartQuantityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartQuantityChanged&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,lineId,quantity);

@override
String toString() {
  return 'CartEvent.quantityChanged(lineId: $lineId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $CartQuantityChangedCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartQuantityChangedCopyWith(CartQuantityChanged value, $Res Function(CartQuantityChanged) _then) = _$CartQuantityChangedCopyWithImpl;
@useResult
$Res call({
 String lineId, int quantity
});




}
/// @nodoc
class _$CartQuantityChangedCopyWithImpl<$Res>
    implements $CartQuantityChangedCopyWith<$Res> {
  _$CartQuantityChangedCopyWithImpl(this._self, this._then);

  final CartQuantityChanged _self;
  final $Res Function(CartQuantityChanged) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lineId = null,Object? quantity = null,}) {
  return _then(CartQuantityChanged(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CartItemRemoved implements CartEvent {
  const CartItemRemoved(this.lineId);
  

 final  String lineId;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemRemovedCopyWith<CartItemRemoved> get copyWith => _$CartItemRemovedCopyWithImpl<CartItemRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItemRemoved&&(identical(other.lineId, lineId) || other.lineId == lineId));
}


@override
int get hashCode => Object.hash(runtimeType,lineId);

@override
String toString() {
  return 'CartEvent.itemRemoved(lineId: $lineId)';
}


}

/// @nodoc
abstract mixin class $CartItemRemovedCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartItemRemovedCopyWith(CartItemRemoved value, $Res Function(CartItemRemoved) _then) = _$CartItemRemovedCopyWithImpl;
@useResult
$Res call({
 String lineId
});




}
/// @nodoc
class _$CartItemRemovedCopyWithImpl<$Res>
    implements $CartItemRemovedCopyWith<$Res> {
  _$CartItemRemovedCopyWithImpl(this._self, this._then);

  final CartItemRemoved _self;
  final $Res Function(CartItemRemoved) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lineId = null,}) {
  return _then(CartItemRemoved(
null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CartUndoRemoveRequested implements CartEvent {
  const CartUndoRemoveRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartUndoRemoveRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.undoRemoveRequested()';
}


}




/// @nodoc


class CartActionFailureCleared implements CartEvent {
  const CartActionFailureCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartActionFailureCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.actionFailureCleared()';
}


}




/// @nodoc
mixin _$CartState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartState()';
}


}

/// @nodoc
class $CartStateCopyWith<$Res>  {
$CartStateCopyWith(CartState _, $Res Function(CartState) __);
}


/// Adds pattern-matching-related methods to [CartState].
extension CartStatePatterns on CartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CartLoading value)?  loading,TResult Function( CartLoaded value)?  loaded,TResult Function( CartError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CartLoading() when loading != null:
return loading(_that);case CartLoaded() when loaded != null:
return loaded(_that);case CartError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CartLoading value)  loading,required TResult Function( CartLoaded value)  loaded,required TResult Function( CartError value)  error,}){
final _that = this;
switch (_that) {
case CartLoading():
return loading(_that);case CartLoaded():
return loaded(_that);case CartError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CartLoading value)?  loading,TResult? Function( CartLoaded value)?  loaded,TResult? Function( CartError value)?  error,}){
final _that = this;
switch (_that) {
case CartLoading() when loading != null:
return loading(_that);case CartLoaded() when loaded != null:
return loaded(_that);case CartError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Cart cart,  Failure? actionFailure,  int addSuccessSignal,  int removeSuccessSignal)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CartLoading() when loading != null:
return loading();case CartLoaded() when loaded != null:
return loaded(_that.cart,_that.actionFailure,_that.addSuccessSignal,_that.removeSuccessSignal);case CartError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Cart cart,  Failure? actionFailure,  int addSuccessSignal,  int removeSuccessSignal)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case CartLoading():
return loading();case CartLoaded():
return loaded(_that.cart,_that.actionFailure,_that.addSuccessSignal,_that.removeSuccessSignal);case CartError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Cart cart,  Failure? actionFailure,  int addSuccessSignal,  int removeSuccessSignal)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case CartLoading() when loading != null:
return loading();case CartLoaded() when loaded != null:
return loaded(_that.cart,_that.actionFailure,_that.addSuccessSignal,_that.removeSuccessSignal);case CartError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CartLoading extends CartState {
  const CartLoading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartState.loading()';
}


}




/// @nodoc


class CartLoaded extends CartState {
  const CartLoaded({required this.cart, this.actionFailure, this.addSuccessSignal = 0, this.removeSuccessSignal = 0}): super._();
  

 final  Cart cart;
 final  Failure? actionFailure;
@JsonKey() final  int addSuccessSignal;
@JsonKey() final  int removeSuccessSignal;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartLoadedCopyWith<CartLoaded> get copyWith => _$CartLoadedCopyWithImpl<CartLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartLoaded&&(identical(other.cart, cart) || other.cart == cart)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure)&&(identical(other.addSuccessSignal, addSuccessSignal) || other.addSuccessSignal == addSuccessSignal)&&(identical(other.removeSuccessSignal, removeSuccessSignal) || other.removeSuccessSignal == removeSuccessSignal));
}


@override
int get hashCode => Object.hash(runtimeType,cart,actionFailure,addSuccessSignal,removeSuccessSignal);

@override
String toString() {
  return 'CartState.loaded(cart: $cart, actionFailure: $actionFailure, addSuccessSignal: $addSuccessSignal, removeSuccessSignal: $removeSuccessSignal)';
}


}

/// @nodoc
abstract mixin class $CartLoadedCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory $CartLoadedCopyWith(CartLoaded value, $Res Function(CartLoaded) _then) = _$CartLoadedCopyWithImpl;
@useResult
$Res call({
 Cart cart, Failure? actionFailure, int addSuccessSignal, int removeSuccessSignal
});


$CartCopyWith<$Res> get cart;$FailureCopyWith<$Res>? get actionFailure;

}
/// @nodoc
class _$CartLoadedCopyWithImpl<$Res>
    implements $CartLoadedCopyWith<$Res> {
  _$CartLoadedCopyWithImpl(this._self, this._then);

  final CartLoaded _self;
  final $Res Function(CartLoaded) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cart = null,Object? actionFailure = freezed,Object? addSuccessSignal = null,Object? removeSuccessSignal = null,}) {
  return _then(CartLoaded(
cart: null == cart ? _self.cart : cart // ignore: cast_nullable_to_non_nullable
as Cart,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,addSuccessSignal: null == addSuccessSignal ? _self.addSuccessSignal : addSuccessSignal // ignore: cast_nullable_to_non_nullable
as int,removeSuccessSignal: null == removeSuccessSignal ? _self.removeSuccessSignal : removeSuccessSignal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CartCopyWith<$Res> get cart {
  
  return $CartCopyWith<$Res>(_self.cart, (value) {
    return _then(_self.copyWith(cart: value));
  });
}/// Create a copy of CartState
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
}
}

/// @nodoc


class CartError extends CartState {
  const CartError(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartErrorCopyWith<CartError> get copyWith => _$CartErrorCopyWithImpl<CartError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'CartState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CartErrorCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory $CartErrorCopyWith(CartError value, $Res Function(CartError) _then) = _$CartErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CartErrorCopyWithImpl<$Res>
    implements $CartErrorCopyWith<$Res> {
  _$CartErrorCopyWithImpl(this._self, this._then);

  final CartError _self;
  final $Res Function(CartError) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CartError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CartState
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
