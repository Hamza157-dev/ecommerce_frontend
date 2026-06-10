// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewState()';
}


}

/// @nodoc
class $ReviewStateCopyWith<$Res>  {
$ReviewStateCopyWith(ReviewState _, $Res Function(ReviewState) __);
}


/// Adds pattern-matching-related methods to [ReviewState].
extension ReviewStatePatterns on ReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReviewInitial value)?  initial,TResult Function( ReviewLoading value)?  loading,TResult Function( ReviewLoaded value)?  loaded,TResult Function( ReviewCreated value)?  reviewCreated,TResult Function( ReviewUpdated value)?  reviewUpdated,TResult Function( ReviewDeleted value)?  reviewDeleted,TResult Function( ReviewError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReviewInitial() when initial != null:
return initial(_that);case ReviewLoading() when loading != null:
return loading(_that);case ReviewLoaded() when loaded != null:
return loaded(_that);case ReviewCreated() when reviewCreated != null:
return reviewCreated(_that);case ReviewUpdated() when reviewUpdated != null:
return reviewUpdated(_that);case ReviewDeleted() when reviewDeleted != null:
return reviewDeleted(_that);case ReviewError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReviewInitial value)  initial,required TResult Function( ReviewLoading value)  loading,required TResult Function( ReviewLoaded value)  loaded,required TResult Function( ReviewCreated value)  reviewCreated,required TResult Function( ReviewUpdated value)  reviewUpdated,required TResult Function( ReviewDeleted value)  reviewDeleted,required TResult Function( ReviewError value)  error,}){
final _that = this;
switch (_that) {
case ReviewInitial():
return initial(_that);case ReviewLoading():
return loading(_that);case ReviewLoaded():
return loaded(_that);case ReviewCreated():
return reviewCreated(_that);case ReviewUpdated():
return reviewUpdated(_that);case ReviewDeleted():
return reviewDeleted(_that);case ReviewError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReviewInitial value)?  initial,TResult? Function( ReviewLoading value)?  loading,TResult? Function( ReviewLoaded value)?  loaded,TResult? Function( ReviewCreated value)?  reviewCreated,TResult? Function( ReviewUpdated value)?  reviewUpdated,TResult? Function( ReviewDeleted value)?  reviewDeleted,TResult? Function( ReviewError value)?  error,}){
final _that = this;
switch (_that) {
case ReviewInitial() when initial != null:
return initial(_that);case ReviewLoading() when loading != null:
return loading(_that);case ReviewLoaded() when loaded != null:
return loaded(_that);case ReviewCreated() when reviewCreated != null:
return reviewCreated(_that);case ReviewUpdated() when reviewUpdated != null:
return reviewUpdated(_that);case ReviewDeleted() when reviewDeleted != null:
return reviewDeleted(_that);case ReviewError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ReviewEntity> reviews,  PaginationEntity? pagination)?  loaded,TResult Function( ReviewEntity review)?  reviewCreated,TResult Function( ReviewEntity review)?  reviewUpdated,TResult Function( String? deletedId)?  reviewDeleted,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReviewInitial() when initial != null:
return initial();case ReviewLoading() when loading != null:
return loading();case ReviewLoaded() when loaded != null:
return loaded(_that.reviews,_that.pagination);case ReviewCreated() when reviewCreated != null:
return reviewCreated(_that.review);case ReviewUpdated() when reviewUpdated != null:
return reviewUpdated(_that.review);case ReviewDeleted() when reviewDeleted != null:
return reviewDeleted(_that.deletedId);case ReviewError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ReviewEntity> reviews,  PaginationEntity? pagination)  loaded,required TResult Function( ReviewEntity review)  reviewCreated,required TResult Function( ReviewEntity review)  reviewUpdated,required TResult Function( String? deletedId)  reviewDeleted,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ReviewInitial():
return initial();case ReviewLoading():
return loading();case ReviewLoaded():
return loaded(_that.reviews,_that.pagination);case ReviewCreated():
return reviewCreated(_that.review);case ReviewUpdated():
return reviewUpdated(_that.review);case ReviewDeleted():
return reviewDeleted(_that.deletedId);case ReviewError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ReviewEntity> reviews,  PaginationEntity? pagination)?  loaded,TResult? Function( ReviewEntity review)?  reviewCreated,TResult? Function( ReviewEntity review)?  reviewUpdated,TResult? Function( String? deletedId)?  reviewDeleted,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ReviewInitial() when initial != null:
return initial();case ReviewLoading() when loading != null:
return loading();case ReviewLoaded() when loaded != null:
return loaded(_that.reviews,_that.pagination);case ReviewCreated() when reviewCreated != null:
return reviewCreated(_that.review);case ReviewUpdated() when reviewUpdated != null:
return reviewUpdated(_that.review);case ReviewDeleted() when reviewDeleted != null:
return reviewDeleted(_that.deletedId);case ReviewError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ReviewInitial implements ReviewState {
  const ReviewInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewState.initial()';
}


}




/// @nodoc


class ReviewLoading implements ReviewState {
  const ReviewLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewState.loading()';
}


}




/// @nodoc


class ReviewLoaded implements ReviewState {
  const ReviewLoaded({required final  List<ReviewEntity> reviews, this.pagination}): _reviews = reviews;
  

 final  List<ReviewEntity> _reviews;
 List<ReviewEntity> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}

 final  PaginationEntity? pagination;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewLoadedCopyWith<ReviewLoaded> get copyWith => _$ReviewLoadedCopyWithImpl<ReviewLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewLoaded&&const DeepCollectionEquality().equals(other._reviews, _reviews)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_reviews),pagination);

@override
String toString() {
  return 'ReviewState.loaded(reviews: $reviews, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class $ReviewLoadedCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory $ReviewLoadedCopyWith(ReviewLoaded value, $Res Function(ReviewLoaded) _then) = _$ReviewLoadedCopyWithImpl;
@useResult
$Res call({
 List<ReviewEntity> reviews, PaginationEntity? pagination
});




}
/// @nodoc
class _$ReviewLoadedCopyWithImpl<$Res>
    implements $ReviewLoadedCopyWith<$Res> {
  _$ReviewLoadedCopyWithImpl(this._self, this._then);

  final ReviewLoaded _self;
  final $Res Function(ReviewLoaded) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reviews = null,Object? pagination = freezed,}) {
  return _then(ReviewLoaded(
reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<ReviewEntity>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as PaginationEntity?,
  ));
}


}

/// @nodoc


class ReviewCreated implements ReviewState {
  const ReviewCreated({required this.review});
  

 final  ReviewEntity review;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewCreatedCopyWith<ReviewCreated> get copyWith => _$ReviewCreatedCopyWithImpl<ReviewCreated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewCreated&&(identical(other.review, review) || other.review == review));
}


@override
int get hashCode => Object.hash(runtimeType,review);

@override
String toString() {
  return 'ReviewState.reviewCreated(review: $review)';
}


}

/// @nodoc
abstract mixin class $ReviewCreatedCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory $ReviewCreatedCopyWith(ReviewCreated value, $Res Function(ReviewCreated) _then) = _$ReviewCreatedCopyWithImpl;
@useResult
$Res call({
 ReviewEntity review
});




}
/// @nodoc
class _$ReviewCreatedCopyWithImpl<$Res>
    implements $ReviewCreatedCopyWith<$Res> {
  _$ReviewCreatedCopyWithImpl(this._self, this._then);

  final ReviewCreated _self;
  final $Res Function(ReviewCreated) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? review = null,}) {
  return _then(ReviewCreated(
review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewEntity,
  ));
}


}

/// @nodoc


class ReviewUpdated implements ReviewState {
  const ReviewUpdated({required this.review});
  

 final  ReviewEntity review;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewUpdatedCopyWith<ReviewUpdated> get copyWith => _$ReviewUpdatedCopyWithImpl<ReviewUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewUpdated&&(identical(other.review, review) || other.review == review));
}


@override
int get hashCode => Object.hash(runtimeType,review);

@override
String toString() {
  return 'ReviewState.reviewUpdated(review: $review)';
}


}

/// @nodoc
abstract mixin class $ReviewUpdatedCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory $ReviewUpdatedCopyWith(ReviewUpdated value, $Res Function(ReviewUpdated) _then) = _$ReviewUpdatedCopyWithImpl;
@useResult
$Res call({
 ReviewEntity review
});




}
/// @nodoc
class _$ReviewUpdatedCopyWithImpl<$Res>
    implements $ReviewUpdatedCopyWith<$Res> {
  _$ReviewUpdatedCopyWithImpl(this._self, this._then);

  final ReviewUpdated _self;
  final $Res Function(ReviewUpdated) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? review = null,}) {
  return _then(ReviewUpdated(
review: null == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as ReviewEntity,
  ));
}


}

/// @nodoc


class ReviewDeleted implements ReviewState {
  const ReviewDeleted({this.deletedId});
  

 final  String? deletedId;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewDeletedCopyWith<ReviewDeleted> get copyWith => _$ReviewDeletedCopyWithImpl<ReviewDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewDeleted&&(identical(other.deletedId, deletedId) || other.deletedId == deletedId));
}


@override
int get hashCode => Object.hash(runtimeType,deletedId);

@override
String toString() {
  return 'ReviewState.reviewDeleted(deletedId: $deletedId)';
}


}

/// @nodoc
abstract mixin class $ReviewDeletedCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory $ReviewDeletedCopyWith(ReviewDeleted value, $Res Function(ReviewDeleted) _then) = _$ReviewDeletedCopyWithImpl;
@useResult
$Res call({
 String? deletedId
});




}
/// @nodoc
class _$ReviewDeletedCopyWithImpl<$Res>
    implements $ReviewDeletedCopyWith<$Res> {
  _$ReviewDeletedCopyWithImpl(this._self, this._then);

  final ReviewDeleted _self;
  final $Res Function(ReviewDeleted) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deletedId = freezed,}) {
  return _then(ReviewDeleted(
deletedId: freezed == deletedId ? _self.deletedId : deletedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ReviewError implements ReviewState {
  const ReviewError({required this.message});
  

 final  String message;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewErrorCopyWith<ReviewError> get copyWith => _$ReviewErrorCopyWithImpl<ReviewError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ReviewState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ReviewErrorCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory $ReviewErrorCopyWith(ReviewError value, $Res Function(ReviewError) _then) = _$ReviewErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ReviewErrorCopyWithImpl<$Res>
    implements $ReviewErrorCopyWith<$Res> {
  _$ReviewErrorCopyWithImpl(this._self, this._then);

  final ReviewError _self;
  final $Res Function(ReviewError) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ReviewError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
