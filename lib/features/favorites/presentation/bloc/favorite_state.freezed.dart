// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoriteState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoriteState()';
}


}

/// @nodoc
class $FavoriteStateCopyWith<$Res>  {
$FavoriteStateCopyWith(FavoriteState _, $Res Function(FavoriteState) __);
}


/// Adds pattern-matching-related methods to [FavoriteState].
extension FavoriteStatePatterns on FavoriteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FavoriteInitial value)?  initial,TResult Function( FavoriteLoading value)?  loading,TResult Function( FavoriteLoaded value)?  loaded,TResult Function( FavoriteError value)?  error,TResult Function( FavoriteSuccess value)?  success,TResult Function( FavoriteChecked value)?  checked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FavoriteInitial() when initial != null:
return initial(_that);case FavoriteLoading() when loading != null:
return loading(_that);case FavoriteLoaded() when loaded != null:
return loaded(_that);case FavoriteError() when error != null:
return error(_that);case FavoriteSuccess() when success != null:
return success(_that);case FavoriteChecked() when checked != null:
return checked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FavoriteInitial value)  initial,required TResult Function( FavoriteLoading value)  loading,required TResult Function( FavoriteLoaded value)  loaded,required TResult Function( FavoriteError value)  error,required TResult Function( FavoriteSuccess value)  success,required TResult Function( FavoriteChecked value)  checked,}){
final _that = this;
switch (_that) {
case FavoriteInitial():
return initial(_that);case FavoriteLoading():
return loading(_that);case FavoriteLoaded():
return loaded(_that);case FavoriteError():
return error(_that);case FavoriteSuccess():
return success(_that);case FavoriteChecked():
return checked(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FavoriteInitial value)?  initial,TResult? Function( FavoriteLoading value)?  loading,TResult? Function( FavoriteLoaded value)?  loaded,TResult? Function( FavoriteError value)?  error,TResult? Function( FavoriteSuccess value)?  success,TResult? Function( FavoriteChecked value)?  checked,}){
final _that = this;
switch (_that) {
case FavoriteInitial() when initial != null:
return initial(_that);case FavoriteLoading() when loading != null:
return loading(_that);case FavoriteLoaded() when loaded != null:
return loaded(_that);case FavoriteError() when error != null:
return error(_that);case FavoriteSuccess() when success != null:
return success(_that);case FavoriteChecked() when checked != null:
return checked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<String> favoriteProductIds)?  loaded,TResult Function( String message)?  error,TResult Function( String? message)?  success,TResult Function( String productId,  bool isFavorited)?  checked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FavoriteInitial() when initial != null:
return initial();case FavoriteLoading() when loading != null:
return loading();case FavoriteLoaded() when loaded != null:
return loaded(_that.favoriteProductIds);case FavoriteError() when error != null:
return error(_that.message);case FavoriteSuccess() when success != null:
return success(_that.message);case FavoriteChecked() when checked != null:
return checked(_that.productId,_that.isFavorited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<String> favoriteProductIds)  loaded,required TResult Function( String message)  error,required TResult Function( String? message)  success,required TResult Function( String productId,  bool isFavorited)  checked,}) {final _that = this;
switch (_that) {
case FavoriteInitial():
return initial();case FavoriteLoading():
return loading();case FavoriteLoaded():
return loaded(_that.favoriteProductIds);case FavoriteError():
return error(_that.message);case FavoriteSuccess():
return success(_that.message);case FavoriteChecked():
return checked(_that.productId,_that.isFavorited);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<String> favoriteProductIds)?  loaded,TResult? Function( String message)?  error,TResult? Function( String? message)?  success,TResult? Function( String productId,  bool isFavorited)?  checked,}) {final _that = this;
switch (_that) {
case FavoriteInitial() when initial != null:
return initial();case FavoriteLoading() when loading != null:
return loading();case FavoriteLoaded() when loaded != null:
return loaded(_that.favoriteProductIds);case FavoriteError() when error != null:
return error(_that.message);case FavoriteSuccess() when success != null:
return success(_that.message);case FavoriteChecked() when checked != null:
return checked(_that.productId,_that.isFavorited);case _:
  return null;

}
}

}

/// @nodoc


class FavoriteInitial implements FavoriteState {
  const FavoriteInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoriteState.initial()';
}


}




/// @nodoc


class FavoriteLoading implements FavoriteState {
  const FavoriteLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoriteState.loading()';
}


}




/// @nodoc


class FavoriteLoaded implements FavoriteState {
  const FavoriteLoaded({required final  List<String> favoriteProductIds}): _favoriteProductIds = favoriteProductIds;
  

 final  List<String> _favoriteProductIds;
 List<String> get favoriteProductIds {
  if (_favoriteProductIds is EqualUnmodifiableListView) return _favoriteProductIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favoriteProductIds);
}


/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteLoadedCopyWith<FavoriteLoaded> get copyWith => _$FavoriteLoadedCopyWithImpl<FavoriteLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteLoaded&&const DeepCollectionEquality().equals(other._favoriteProductIds, _favoriteProductIds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_favoriteProductIds));

@override
String toString() {
  return 'FavoriteState.loaded(favoriteProductIds: $favoriteProductIds)';
}


}

/// @nodoc
abstract mixin class $FavoriteLoadedCopyWith<$Res> implements $FavoriteStateCopyWith<$Res> {
  factory $FavoriteLoadedCopyWith(FavoriteLoaded value, $Res Function(FavoriteLoaded) _then) = _$FavoriteLoadedCopyWithImpl;
@useResult
$Res call({
 List<String> favoriteProductIds
});




}
/// @nodoc
class _$FavoriteLoadedCopyWithImpl<$Res>
    implements $FavoriteLoadedCopyWith<$Res> {
  _$FavoriteLoadedCopyWithImpl(this._self, this._then);

  final FavoriteLoaded _self;
  final $Res Function(FavoriteLoaded) _then;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? favoriteProductIds = null,}) {
  return _then(FavoriteLoaded(
favoriteProductIds: null == favoriteProductIds ? _self._favoriteProductIds : favoriteProductIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class FavoriteError implements FavoriteState {
  const FavoriteError({required this.message});
  

 final  String message;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteErrorCopyWith<FavoriteError> get copyWith => _$FavoriteErrorCopyWithImpl<FavoriteError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FavoriteState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $FavoriteErrorCopyWith<$Res> implements $FavoriteStateCopyWith<$Res> {
  factory $FavoriteErrorCopyWith(FavoriteError value, $Res Function(FavoriteError) _then) = _$FavoriteErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$FavoriteErrorCopyWithImpl<$Res>
    implements $FavoriteErrorCopyWith<$Res> {
  _$FavoriteErrorCopyWithImpl(this._self, this._then);

  final FavoriteError _self;
  final $Res Function(FavoriteError) _then;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(FavoriteError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FavoriteSuccess implements FavoriteState {
  const FavoriteSuccess({this.message});
  

 final  String? message;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteSuccessCopyWith<FavoriteSuccess> get copyWith => _$FavoriteSuccessCopyWithImpl<FavoriteSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FavoriteState.success(message: $message)';
}


}

/// @nodoc
abstract mixin class $FavoriteSuccessCopyWith<$Res> implements $FavoriteStateCopyWith<$Res> {
  factory $FavoriteSuccessCopyWith(FavoriteSuccess value, $Res Function(FavoriteSuccess) _then) = _$FavoriteSuccessCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$FavoriteSuccessCopyWithImpl<$Res>
    implements $FavoriteSuccessCopyWith<$Res> {
  _$FavoriteSuccessCopyWithImpl(this._self, this._then);

  final FavoriteSuccess _self;
  final $Res Function(FavoriteSuccess) _then;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(FavoriteSuccess(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class FavoriteChecked implements FavoriteState {
  const FavoriteChecked({required this.productId, required this.isFavorited});
  

 final  String productId;
 final  bool isFavorited;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteCheckedCopyWith<FavoriteChecked> get copyWith => _$FavoriteCheckedCopyWithImpl<FavoriteChecked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteChecked&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited));
}


@override
int get hashCode => Object.hash(runtimeType,productId,isFavorited);

@override
String toString() {
  return 'FavoriteState.checked(productId: $productId, isFavorited: $isFavorited)';
}


}

/// @nodoc
abstract mixin class $FavoriteCheckedCopyWith<$Res> implements $FavoriteStateCopyWith<$Res> {
  factory $FavoriteCheckedCopyWith(FavoriteChecked value, $Res Function(FavoriteChecked) _then) = _$FavoriteCheckedCopyWithImpl;
@useResult
$Res call({
 String productId, bool isFavorited
});




}
/// @nodoc
class _$FavoriteCheckedCopyWithImpl<$Res>
    implements $FavoriteCheckedCopyWith<$Res> {
  _$FavoriteCheckedCopyWithImpl(this._self, this._then);

  final FavoriteChecked _self;
  final $Res Function(FavoriteChecked) _then;

/// Create a copy of FavoriteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? isFavorited = null,}) {
  return _then(FavoriteChecked(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
