// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewEvent()';
}


}

/// @nodoc
class $ReviewEventCopyWith<$Res>  {
$ReviewEventCopyWith(ReviewEvent _, $Res Function(ReviewEvent) __);
}


/// Adds pattern-matching-related methods to [ReviewEvent].
extension ReviewEventPatterns on ReviewEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetReviewsByProductEvent value)?  getReviewsByProduct,TResult Function( GetMyReviewsEvent value)?  getMyReviews,TResult Function( CreateReviewEvent value)?  createReview,TResult Function( UpdateReviewEvent value)?  updateReview,TResult Function( DeleteReviewEvent value)?  deleteReview,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetReviewsByProductEvent() when getReviewsByProduct != null:
return getReviewsByProduct(_that);case GetMyReviewsEvent() when getMyReviews != null:
return getMyReviews(_that);case CreateReviewEvent() when createReview != null:
return createReview(_that);case UpdateReviewEvent() when updateReview != null:
return updateReview(_that);case DeleteReviewEvent() when deleteReview != null:
return deleteReview(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetReviewsByProductEvent value)  getReviewsByProduct,required TResult Function( GetMyReviewsEvent value)  getMyReviews,required TResult Function( CreateReviewEvent value)  createReview,required TResult Function( UpdateReviewEvent value)  updateReview,required TResult Function( DeleteReviewEvent value)  deleteReview,}){
final _that = this;
switch (_that) {
case GetReviewsByProductEvent():
return getReviewsByProduct(_that);case GetMyReviewsEvent():
return getMyReviews(_that);case CreateReviewEvent():
return createReview(_that);case UpdateReviewEvent():
return updateReview(_that);case DeleteReviewEvent():
return deleteReview(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetReviewsByProductEvent value)?  getReviewsByProduct,TResult? Function( GetMyReviewsEvent value)?  getMyReviews,TResult? Function( CreateReviewEvent value)?  createReview,TResult? Function( UpdateReviewEvent value)?  updateReview,TResult? Function( DeleteReviewEvent value)?  deleteReview,}){
final _that = this;
switch (_that) {
case GetReviewsByProductEvent() when getReviewsByProduct != null:
return getReviewsByProduct(_that);case GetMyReviewsEvent() when getMyReviews != null:
return getMyReviews(_that);case CreateReviewEvent() when createReview != null:
return createReview(_that);case UpdateReviewEvent() when updateReview != null:
return updateReview(_that);case DeleteReviewEvent() when deleteReview != null:
return deleteReview(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String productId)?  getReviewsByProduct,TResult Function()?  getMyReviews,TResult Function( CreateReviewRequest request)?  createReview,TResult Function( String id,  UpdateReviewRequest request)?  updateReview,TResult Function( String id)?  deleteReview,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetReviewsByProductEvent() when getReviewsByProduct != null:
return getReviewsByProduct(_that.productId);case GetMyReviewsEvent() when getMyReviews != null:
return getMyReviews();case CreateReviewEvent() when createReview != null:
return createReview(_that.request);case UpdateReviewEvent() when updateReview != null:
return updateReview(_that.id,_that.request);case DeleteReviewEvent() when deleteReview != null:
return deleteReview(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String productId)  getReviewsByProduct,required TResult Function()  getMyReviews,required TResult Function( CreateReviewRequest request)  createReview,required TResult Function( String id,  UpdateReviewRequest request)  updateReview,required TResult Function( String id)  deleteReview,}) {final _that = this;
switch (_that) {
case GetReviewsByProductEvent():
return getReviewsByProduct(_that.productId);case GetMyReviewsEvent():
return getMyReviews();case CreateReviewEvent():
return createReview(_that.request);case UpdateReviewEvent():
return updateReview(_that.id,_that.request);case DeleteReviewEvent():
return deleteReview(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String productId)?  getReviewsByProduct,TResult? Function()?  getMyReviews,TResult? Function( CreateReviewRequest request)?  createReview,TResult? Function( String id,  UpdateReviewRequest request)?  updateReview,TResult? Function( String id)?  deleteReview,}) {final _that = this;
switch (_that) {
case GetReviewsByProductEvent() when getReviewsByProduct != null:
return getReviewsByProduct(_that.productId);case GetMyReviewsEvent() when getMyReviews != null:
return getMyReviews();case CreateReviewEvent() when createReview != null:
return createReview(_that.request);case UpdateReviewEvent() when updateReview != null:
return updateReview(_that.id,_that.request);case DeleteReviewEvent() when deleteReview != null:
return deleteReview(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class GetReviewsByProductEvent implements ReviewEvent {
  const GetReviewsByProductEvent({required this.productId});
  

 final  String productId;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetReviewsByProductEventCopyWith<GetReviewsByProductEvent> get copyWith => _$GetReviewsByProductEventCopyWithImpl<GetReviewsByProductEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetReviewsByProductEvent&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'ReviewEvent.getReviewsByProduct(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $GetReviewsByProductEventCopyWith<$Res> implements $ReviewEventCopyWith<$Res> {
  factory $GetReviewsByProductEventCopyWith(GetReviewsByProductEvent value, $Res Function(GetReviewsByProductEvent) _then) = _$GetReviewsByProductEventCopyWithImpl;
@useResult
$Res call({
 String productId
});




}
/// @nodoc
class _$GetReviewsByProductEventCopyWithImpl<$Res>
    implements $GetReviewsByProductEventCopyWith<$Res> {
  _$GetReviewsByProductEventCopyWithImpl(this._self, this._then);

  final GetReviewsByProductEvent _self;
  final $Res Function(GetReviewsByProductEvent) _then;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(GetReviewsByProductEvent(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GetMyReviewsEvent implements ReviewEvent {
  const GetMyReviewsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetMyReviewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewEvent.getMyReviews()';
}


}




/// @nodoc


class CreateReviewEvent implements ReviewEvent {
  const CreateReviewEvent({required this.request});
  

 final  CreateReviewRequest request;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateReviewEventCopyWith<CreateReviewEvent> get copyWith => _$CreateReviewEventCopyWithImpl<CreateReviewEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateReviewEvent&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'ReviewEvent.createReview(request: $request)';
}


}

/// @nodoc
abstract mixin class $CreateReviewEventCopyWith<$Res> implements $ReviewEventCopyWith<$Res> {
  factory $CreateReviewEventCopyWith(CreateReviewEvent value, $Res Function(CreateReviewEvent) _then) = _$CreateReviewEventCopyWithImpl;
@useResult
$Res call({
 CreateReviewRequest request
});




}
/// @nodoc
class _$CreateReviewEventCopyWithImpl<$Res>
    implements $CreateReviewEventCopyWith<$Res> {
  _$CreateReviewEventCopyWithImpl(this._self, this._then);

  final CreateReviewEvent _self;
  final $Res Function(CreateReviewEvent) _then;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(CreateReviewEvent(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateReviewRequest,
  ));
}


}

/// @nodoc


class UpdateReviewEvent implements ReviewEvent {
  const UpdateReviewEvent({required this.id, required this.request});
  

 final  String id;
 final  UpdateReviewRequest request;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateReviewEventCopyWith<UpdateReviewEvent> get copyWith => _$UpdateReviewEventCopyWithImpl<UpdateReviewEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateReviewEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,id,request);

@override
String toString() {
  return 'ReviewEvent.updateReview(id: $id, request: $request)';
}


}

/// @nodoc
abstract mixin class $UpdateReviewEventCopyWith<$Res> implements $ReviewEventCopyWith<$Res> {
  factory $UpdateReviewEventCopyWith(UpdateReviewEvent value, $Res Function(UpdateReviewEvent) _then) = _$UpdateReviewEventCopyWithImpl;
@useResult
$Res call({
 String id, UpdateReviewRequest request
});




}
/// @nodoc
class _$UpdateReviewEventCopyWithImpl<$Res>
    implements $UpdateReviewEventCopyWith<$Res> {
  _$UpdateReviewEventCopyWithImpl(this._self, this._then);

  final UpdateReviewEvent _self;
  final $Res Function(UpdateReviewEvent) _then;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? request = null,}) {
  return _then(UpdateReviewEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as UpdateReviewRequest,
  ));
}


}

/// @nodoc


class DeleteReviewEvent implements ReviewEvent {
  const DeleteReviewEvent({required this.id});
  

 final  String id;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteReviewEventCopyWith<DeleteReviewEvent> get copyWith => _$DeleteReviewEventCopyWithImpl<DeleteReviewEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteReviewEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ReviewEvent.deleteReview(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteReviewEventCopyWith<$Res> implements $ReviewEventCopyWith<$Res> {
  factory $DeleteReviewEventCopyWith(DeleteReviewEvent value, $Res Function(DeleteReviewEvent) _then) = _$DeleteReviewEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteReviewEventCopyWithImpl<$Res>
    implements $DeleteReviewEventCopyWith<$Res> {
  _$DeleteReviewEventCopyWithImpl(this._self, this._then);

  final DeleteReviewEvent _self;
  final $Res Function(DeleteReviewEvent) _then;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteReviewEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
