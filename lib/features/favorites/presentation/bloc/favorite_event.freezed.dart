// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoriteEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoriteEvent()';
}


}

/// @nodoc
class $FavoriteEventCopyWith<$Res>  {
$FavoriteEventCopyWith(FavoriteEvent _, $Res Function(FavoriteEvent) __);
}


/// Adds pattern-matching-related methods to [FavoriteEvent].
extension FavoriteEventPatterns on FavoriteEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetFavoritesEvent value)?  getFavorites,TResult Function( AddToFavoritesEvent value)?  addToFavorites,TResult Function( RemoveFromFavoritesEvent value)?  removeFromFavorites,TResult Function( CheckFavoriteEvent value)?  checkFavorite,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetFavoritesEvent() when getFavorites != null:
return getFavorites(_that);case AddToFavoritesEvent() when addToFavorites != null:
return addToFavorites(_that);case RemoveFromFavoritesEvent() when removeFromFavorites != null:
return removeFromFavorites(_that);case CheckFavoriteEvent() when checkFavorite != null:
return checkFavorite(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetFavoritesEvent value)  getFavorites,required TResult Function( AddToFavoritesEvent value)  addToFavorites,required TResult Function( RemoveFromFavoritesEvent value)  removeFromFavorites,required TResult Function( CheckFavoriteEvent value)  checkFavorite,}){
final _that = this;
switch (_that) {
case GetFavoritesEvent():
return getFavorites(_that);case AddToFavoritesEvent():
return addToFavorites(_that);case RemoveFromFavoritesEvent():
return removeFromFavorites(_that);case CheckFavoriteEvent():
return checkFavorite(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetFavoritesEvent value)?  getFavorites,TResult? Function( AddToFavoritesEvent value)?  addToFavorites,TResult? Function( RemoveFromFavoritesEvent value)?  removeFromFavorites,TResult? Function( CheckFavoriteEvent value)?  checkFavorite,}){
final _that = this;
switch (_that) {
case GetFavoritesEvent() when getFavorites != null:
return getFavorites(_that);case AddToFavoritesEvent() when addToFavorites != null:
return addToFavorites(_that);case RemoveFromFavoritesEvent() when removeFromFavorites != null:
return removeFromFavorites(_that);case CheckFavoriteEvent() when checkFavorite != null:
return checkFavorite(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getFavorites,TResult Function( String productId)?  addToFavorites,TResult Function( String productId)?  removeFromFavorites,TResult Function( String productId)?  checkFavorite,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetFavoritesEvent() when getFavorites != null:
return getFavorites();case AddToFavoritesEvent() when addToFavorites != null:
return addToFavorites(_that.productId);case RemoveFromFavoritesEvent() when removeFromFavorites != null:
return removeFromFavorites(_that.productId);case CheckFavoriteEvent() when checkFavorite != null:
return checkFavorite(_that.productId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getFavorites,required TResult Function( String productId)  addToFavorites,required TResult Function( String productId)  removeFromFavorites,required TResult Function( String productId)  checkFavorite,}) {final _that = this;
switch (_that) {
case GetFavoritesEvent():
return getFavorites();case AddToFavoritesEvent():
return addToFavorites(_that.productId);case RemoveFromFavoritesEvent():
return removeFromFavorites(_that.productId);case CheckFavoriteEvent():
return checkFavorite(_that.productId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getFavorites,TResult? Function( String productId)?  addToFavorites,TResult? Function( String productId)?  removeFromFavorites,TResult? Function( String productId)?  checkFavorite,}) {final _that = this;
switch (_that) {
case GetFavoritesEvent() when getFavorites != null:
return getFavorites();case AddToFavoritesEvent() when addToFavorites != null:
return addToFavorites(_that.productId);case RemoveFromFavoritesEvent() when removeFromFavorites != null:
return removeFromFavorites(_that.productId);case CheckFavoriteEvent() when checkFavorite != null:
return checkFavorite(_that.productId);case _:
  return null;

}
}

}

/// @nodoc


class GetFavoritesEvent implements FavoriteEvent {
  const GetFavoritesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetFavoritesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavoriteEvent.getFavorites()';
}


}




/// @nodoc


class AddToFavoritesEvent implements FavoriteEvent {
  const AddToFavoritesEvent({required this.productId});
  

 final  String productId;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToFavoritesEventCopyWith<AddToFavoritesEvent> get copyWith => _$AddToFavoritesEventCopyWithImpl<AddToFavoritesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToFavoritesEvent&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'FavoriteEvent.addToFavorites(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $AddToFavoritesEventCopyWith<$Res> implements $FavoriteEventCopyWith<$Res> {
  factory $AddToFavoritesEventCopyWith(AddToFavoritesEvent value, $Res Function(AddToFavoritesEvent) _then) = _$AddToFavoritesEventCopyWithImpl;
@useResult
$Res call({
 String productId
});




}
/// @nodoc
class _$AddToFavoritesEventCopyWithImpl<$Res>
    implements $AddToFavoritesEventCopyWith<$Res> {
  _$AddToFavoritesEventCopyWithImpl(this._self, this._then);

  final AddToFavoritesEvent _self;
  final $Res Function(AddToFavoritesEvent) _then;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(AddToFavoritesEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveFromFavoritesEvent implements FavoriteEvent {
  const RemoveFromFavoritesEvent({required this.productId});
  

 final  String productId;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveFromFavoritesEventCopyWith<RemoveFromFavoritesEvent> get copyWith => _$RemoveFromFavoritesEventCopyWithImpl<RemoveFromFavoritesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveFromFavoritesEvent&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'FavoriteEvent.removeFromFavorites(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $RemoveFromFavoritesEventCopyWith<$Res> implements $FavoriteEventCopyWith<$Res> {
  factory $RemoveFromFavoritesEventCopyWith(RemoveFromFavoritesEvent value, $Res Function(RemoveFromFavoritesEvent) _then) = _$RemoveFromFavoritesEventCopyWithImpl;
@useResult
$Res call({
 String productId
});




}
/// @nodoc
class _$RemoveFromFavoritesEventCopyWithImpl<$Res>
    implements $RemoveFromFavoritesEventCopyWith<$Res> {
  _$RemoveFromFavoritesEventCopyWithImpl(this._self, this._then);

  final RemoveFromFavoritesEvent _self;
  final $Res Function(RemoveFromFavoritesEvent) _then;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(RemoveFromFavoritesEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CheckFavoriteEvent implements FavoriteEvent {
  const CheckFavoriteEvent({required this.productId});
  

 final  String productId;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckFavoriteEventCopyWith<CheckFavoriteEvent> get copyWith => _$CheckFavoriteEventCopyWithImpl<CheckFavoriteEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckFavoriteEvent&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'FavoriteEvent.checkFavorite(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $CheckFavoriteEventCopyWith<$Res> implements $FavoriteEventCopyWith<$Res> {
  factory $CheckFavoriteEventCopyWith(CheckFavoriteEvent value, $Res Function(CheckFavoriteEvent) _then) = _$CheckFavoriteEventCopyWithImpl;
@useResult
$Res call({
 String productId
});




}
/// @nodoc
class _$CheckFavoriteEventCopyWithImpl<$Res>
    implements $CheckFavoriteEventCopyWith<$Res> {
  _$CheckFavoriteEventCopyWithImpl(this._self, this._then);

  final CheckFavoriteEvent _self;
  final $Res Function(CheckFavoriteEvent) _then;

/// Create a copy of FavoriteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(CheckFavoriteEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
