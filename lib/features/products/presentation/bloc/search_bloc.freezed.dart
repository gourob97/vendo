// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent()';
}


}

/// @nodoc
class $SearchEventCopyWith<$Res>  {
$SearchEventCopyWith(SearchEvent _, $Res Function(SearchEvent) __);
}


/// Adds pattern-matching-related methods to [SearchEvent].
extension SearchEventPatterns on SearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchQueryChanged value)?  queryChanged,TResult Function( SearchCleared value)?  cleared,TResult Function( SearchRetried value)?  retried,TResult Function( SearchFiltersChanged value)?  filtersChanged,TResult Function( SearchFiltersCleared value)?  filtersCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchQueryChanged() when queryChanged != null:
return queryChanged(_that);case SearchCleared() when cleared != null:
return cleared(_that);case SearchRetried() when retried != null:
return retried(_that);case SearchFiltersChanged() when filtersChanged != null:
return filtersChanged(_that);case SearchFiltersCleared() when filtersCleared != null:
return filtersCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchQueryChanged value)  queryChanged,required TResult Function( SearchCleared value)  cleared,required TResult Function( SearchRetried value)  retried,required TResult Function( SearchFiltersChanged value)  filtersChanged,required TResult Function( SearchFiltersCleared value)  filtersCleared,}){
final _that = this;
switch (_that) {
case SearchQueryChanged():
return queryChanged(_that);case SearchCleared():
return cleared(_that);case SearchRetried():
return retried(_that);case SearchFiltersChanged():
return filtersChanged(_that);case SearchFiltersCleared():
return filtersCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchQueryChanged value)?  queryChanged,TResult? Function( SearchCleared value)?  cleared,TResult? Function( SearchRetried value)?  retried,TResult? Function( SearchFiltersChanged value)?  filtersChanged,TResult? Function( SearchFiltersCleared value)?  filtersCleared,}){
final _that = this;
switch (_that) {
case SearchQueryChanged() when queryChanged != null:
return queryChanged(_that);case SearchCleared() when cleared != null:
return cleared(_that);case SearchRetried() when retried != null:
return retried(_that);case SearchFiltersChanged() when filtersChanged != null:
return filtersChanged(_that);case SearchFiltersCleared() when filtersCleared != null:
return filtersCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text)?  queryChanged,TResult Function()?  cleared,TResult Function()?  retried,TResult Function( ProductFilter filter)?  filtersChanged,TResult Function()?  filtersCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchQueryChanged() when queryChanged != null:
return queryChanged(_that.text);case SearchCleared() when cleared != null:
return cleared();case SearchRetried() when retried != null:
return retried();case SearchFiltersChanged() when filtersChanged != null:
return filtersChanged(_that.filter);case SearchFiltersCleared() when filtersCleared != null:
return filtersCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text)  queryChanged,required TResult Function()  cleared,required TResult Function()  retried,required TResult Function( ProductFilter filter)  filtersChanged,required TResult Function()  filtersCleared,}) {final _that = this;
switch (_that) {
case SearchQueryChanged():
return queryChanged(_that.text);case SearchCleared():
return cleared();case SearchRetried():
return retried();case SearchFiltersChanged():
return filtersChanged(_that.filter);case SearchFiltersCleared():
return filtersCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text)?  queryChanged,TResult? Function()?  cleared,TResult? Function()?  retried,TResult? Function( ProductFilter filter)?  filtersChanged,TResult? Function()?  filtersCleared,}) {final _that = this;
switch (_that) {
case SearchQueryChanged() when queryChanged != null:
return queryChanged(_that.text);case SearchCleared() when cleared != null:
return cleared();case SearchRetried() when retried != null:
return retried();case SearchFiltersChanged() when filtersChanged != null:
return filtersChanged(_that.filter);case SearchFiltersCleared() when filtersCleared != null:
return filtersCleared();case _:
  return null;

}
}

}

/// @nodoc


class SearchQueryChanged implements SearchEvent {
  const SearchQueryChanged(this.text);
  

 final  String text;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchQueryChangedCopyWith<SearchQueryChanged> get copyWith => _$SearchQueryChangedCopyWithImpl<SearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchQueryChanged&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'SearchEvent.queryChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class $SearchQueryChangedCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory $SearchQueryChangedCopyWith(SearchQueryChanged value, $Res Function(SearchQueryChanged) _then) = _$SearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$SearchQueryChangedCopyWithImpl<$Res>
    implements $SearchQueryChangedCopyWith<$Res> {
  _$SearchQueryChangedCopyWithImpl(this._self, this._then);

  final SearchQueryChanged _self;
  final $Res Function(SearchQueryChanged) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(SearchQueryChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SearchCleared implements SearchEvent {
  const SearchCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.cleared()';
}


}




/// @nodoc


class SearchRetried implements SearchEvent {
  const SearchRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.retried()';
}


}




/// @nodoc


class SearchFiltersChanged implements SearchEvent {
  const SearchFiltersChanged(this.filter);
  

 final  ProductFilter filter;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchFiltersChangedCopyWith<SearchFiltersChanged> get copyWith => _$SearchFiltersChangedCopyWithImpl<SearchFiltersChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchFiltersChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'SearchEvent.filtersChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchFiltersChangedCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory $SearchFiltersChangedCopyWith(SearchFiltersChanged value, $Res Function(SearchFiltersChanged) _then) = _$SearchFiltersChangedCopyWithImpl;
@useResult
$Res call({
 ProductFilter filter
});




}
/// @nodoc
class _$SearchFiltersChangedCopyWithImpl<$Res>
    implements $SearchFiltersChangedCopyWith<$Res> {
  _$SearchFiltersChangedCopyWithImpl(this._self, this._then);

  final SearchFiltersChanged _self;
  final $Res Function(SearchFiltersChanged) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(SearchFiltersChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class SearchFiltersCleared implements SearchEvent {
  const SearchFiltersCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchFiltersCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.filtersCleared()';
}


}




/// @nodoc
mixin _$SearchState {

 ProductFilter get filter;
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchStateCopyWith<SearchState> get copyWith => _$SearchStateCopyWithImpl<SearchState>(this as SearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchState&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'SearchState(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchStateCopyWith<$Res>  {
  factory $SearchStateCopyWith(SearchState value, $Res Function(SearchState) _then) = _$SearchStateCopyWithImpl;
@useResult
$Res call({
 ProductFilter filter
});




}
/// @nodoc
class _$SearchStateCopyWithImpl<$Res>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._self, this._then);

  final SearchState _self;
  final $Res Function(SearchState) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchState].
extension SearchStatePatterns on SearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchIdle value)?  idle,TResult Function( SearchLoading value)?  loading,TResult Function( SearchLoaded value)?  loaded,TResult Function( SearchError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that);case SearchLoading() when loading != null:
return loading(_that);case SearchLoaded() when loaded != null:
return loaded(_that);case SearchError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchIdle value)  idle,required TResult Function( SearchLoading value)  loading,required TResult Function( SearchLoaded value)  loaded,required TResult Function( SearchError value)  error,}){
final _that = this;
switch (_that) {
case SearchIdle():
return idle(_that);case SearchLoading():
return loading(_that);case SearchLoaded():
return loaded(_that);case SearchError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchIdle value)?  idle,TResult? Function( SearchLoading value)?  loading,TResult? Function( SearchLoaded value)?  loaded,TResult? Function( SearchError value)?  error,}){
final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that);case SearchLoading() when loading != null:
return loading(_that);case SearchLoaded() when loaded != null:
return loaded(_that);case SearchError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductFilter filter)?  idle,TResult Function( ProductFilter filter)?  loading,TResult Function( List<Product> products,  String query,  ProductFilter filter)?  loaded,TResult Function( Failure failure,  String query,  ProductFilter filter)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that.filter);case SearchLoading() when loading != null:
return loading(_that.filter);case SearchLoaded() when loaded != null:
return loaded(_that.products,_that.query,_that.filter);case SearchError() when error != null:
return error(_that.failure,_that.query,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductFilter filter)  idle,required TResult Function( ProductFilter filter)  loading,required TResult Function( List<Product> products,  String query,  ProductFilter filter)  loaded,required TResult Function( Failure failure,  String query,  ProductFilter filter)  error,}) {final _that = this;
switch (_that) {
case SearchIdle():
return idle(_that.filter);case SearchLoading():
return loading(_that.filter);case SearchLoaded():
return loaded(_that.products,_that.query,_that.filter);case SearchError():
return error(_that.failure,_that.query,_that.filter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductFilter filter)?  idle,TResult? Function( ProductFilter filter)?  loading,TResult? Function( List<Product> products,  String query,  ProductFilter filter)?  loaded,TResult? Function( Failure failure,  String query,  ProductFilter filter)?  error,}) {final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that.filter);case SearchLoading() when loading != null:
return loading(_that.filter);case SearchLoaded() when loaded != null:
return loaded(_that.products,_that.query,_that.filter);case SearchError() when error != null:
return error(_that.failure,_that.query,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class SearchIdle extends SearchState {
  const SearchIdle({this.filter = ProductFilter.empty}): super._();
  

@override@JsonKey() final  ProductFilter filter;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchIdleCopyWith<SearchIdle> get copyWith => _$SearchIdleCopyWithImpl<SearchIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchIdle&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'SearchState.idle(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchIdleCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchIdleCopyWith(SearchIdle value, $Res Function(SearchIdle) _then) = _$SearchIdleCopyWithImpl;
@override @useResult
$Res call({
 ProductFilter filter
});




}
/// @nodoc
class _$SearchIdleCopyWithImpl<$Res>
    implements $SearchIdleCopyWith<$Res> {
  _$SearchIdleCopyWithImpl(this._self, this._then);

  final SearchIdle _self;
  final $Res Function(SearchIdle) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(SearchIdle(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class SearchLoading extends SearchState {
  const SearchLoading({this.filter = ProductFilter.empty}): super._();
  

@override@JsonKey() final  ProductFilter filter;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchLoadingCopyWith<SearchLoading> get copyWith => _$SearchLoadingCopyWithImpl<SearchLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchLoading&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'SearchState.loading(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchLoadingCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchLoadingCopyWith(SearchLoading value, $Res Function(SearchLoading) _then) = _$SearchLoadingCopyWithImpl;
@override @useResult
$Res call({
 ProductFilter filter
});




}
/// @nodoc
class _$SearchLoadingCopyWithImpl<$Res>
    implements $SearchLoadingCopyWith<$Res> {
  _$SearchLoadingCopyWithImpl(this._self, this._then);

  final SearchLoading _self;
  final $Res Function(SearchLoading) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(SearchLoading(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class SearchLoaded extends SearchState {
  const SearchLoaded({required final  List<Product> products, required this.query, this.filter = ProductFilter.empty}): _products = products,super._();
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  String query;
@override@JsonKey() final  ProductFilter filter;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchLoadedCopyWith<SearchLoaded> get copyWith => _$SearchLoadedCopyWithImpl<SearchLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchLoaded&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.query, query) || other.query == query)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),query,filter);

@override
String toString() {
  return 'SearchState.loaded(products: $products, query: $query, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchLoadedCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchLoadedCopyWith(SearchLoaded value, $Res Function(SearchLoaded) _then) = _$SearchLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<Product> products, String query, ProductFilter filter
});




}
/// @nodoc
class _$SearchLoadedCopyWithImpl<$Res>
    implements $SearchLoadedCopyWith<$Res> {
  _$SearchLoadedCopyWithImpl(this._self, this._then);

  final SearchLoaded _self;
  final $Res Function(SearchLoaded) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? query = null,Object? filter = null,}) {
  return _then(SearchLoaded(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}


}

/// @nodoc


class SearchError extends SearchState {
  const SearchError({required this.failure, required this.query, this.filter = ProductFilter.empty}): super._();
  

 final  Failure failure;
 final  String query;
@override@JsonKey() final  ProductFilter filter;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchErrorCopyWith<SearchError> get copyWith => _$SearchErrorCopyWithImpl<SearchError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.query, query) || other.query == query)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,failure,query,filter);

@override
String toString() {
  return 'SearchState.error(failure: $failure, query: $query, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $SearchErrorCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchErrorCopyWith(SearchError value, $Res Function(SearchError) _then) = _$SearchErrorCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, String query, ProductFilter filter
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$SearchErrorCopyWithImpl<$Res>
    implements $SearchErrorCopyWith<$Res> {
  _$SearchErrorCopyWithImpl(this._self, this._then);

  final SearchError _self;
  final $Res Function(SearchError) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? query = null,Object? filter = null,}) {
  return _then(SearchError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as ProductFilter,
  ));
}

/// Create a copy of SearchState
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
