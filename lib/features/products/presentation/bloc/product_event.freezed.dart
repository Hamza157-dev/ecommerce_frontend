// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductEvent()';
}


}

/// @nodoc
class $ProductEventCopyWith<$Res>  {
$ProductEventCopyWith(ProductEvent _, $Res Function(ProductEvent) __);
}


/// Adds pattern-matching-related methods to [ProductEvent].
extension ProductEventPatterns on ProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetProductsEvent value)?  getProducts,TResult Function( GetProductByIdEvent value)?  getProductById,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetProductsEvent() when getProducts != null:
return getProducts(_that);case GetProductByIdEvent() when getProductById != null:
return getProductById(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetProductsEvent value)  getProducts,required TResult Function( GetProductByIdEvent value)  getProductById,}){
final _that = this;
switch (_that) {
case GetProductsEvent():
return getProducts(_that);case GetProductByIdEvent():
return getProductById(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetProductsEvent value)?  getProducts,TResult? Function( GetProductByIdEvent value)?  getProductById,}){
final _that = this;
switch (_that) {
case GetProductsEvent() when getProducts != null:
return getProducts(_that);case GetProductByIdEvent() when getProductById != null:
return getProductById(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getProducts,TResult Function( String id)?  getProductById,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetProductsEvent() when getProducts != null:
return getProducts();case GetProductByIdEvent() when getProductById != null:
return getProductById(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getProducts,required TResult Function( String id)  getProductById,}) {final _that = this;
switch (_that) {
case GetProductsEvent():
return getProducts();case GetProductByIdEvent():
return getProductById(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getProducts,TResult? Function( String id)?  getProductById,}) {final _that = this;
switch (_that) {
case GetProductsEvent() when getProducts != null:
return getProducts();case GetProductByIdEvent() when getProductById != null:
return getProductById(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class GetProductsEvent implements ProductEvent {
  const GetProductsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProductsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductEvent.getProducts()';
}


}




/// @nodoc


class GetProductByIdEvent implements ProductEvent {
  const GetProductByIdEvent({required this.id});
  

 final  String id;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetProductByIdEventCopyWith<GetProductByIdEvent> get copyWith => _$GetProductByIdEventCopyWithImpl<GetProductByIdEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProductByIdEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProductEvent.getProductById(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetProductByIdEventCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory $GetProductByIdEventCopyWith(GetProductByIdEvent value, $Res Function(GetProductByIdEvent) _then) = _$GetProductByIdEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$GetProductByIdEventCopyWithImpl<$Res>
    implements $GetProductByIdEventCopyWith<$Res> {
  _$GetProductByIdEventCopyWithImpl(this._self, this._then);

  final GetProductByIdEvent _self;
  final $Res Function(GetProductByIdEvent) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetProductByIdEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
