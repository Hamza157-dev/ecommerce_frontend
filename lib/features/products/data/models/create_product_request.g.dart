// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateProductRequest _$CreateProductRequestFromJson(
  Map<String, dynamic> json,
) => CreateProductRequest(
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  color: json['color'] as String,
  size: (json['size'] as List<dynamic>).map((e) => e as String).toList(),
  description: json['description'] as String,
  image: (json['image'] as List<dynamic>).map((e) => e as String).toList(),
  stock: (json['stock'] as num).toInt(),
  brand: json['brand'] as String,
  category: json['category'] as String,
  discount: json['discount'] == null
      ? null
      : DiscountModel.fromJson(json['discount'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateProductRequestToJson(
  CreateProductRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  'color': instance.color,
  'size': instance.size,
  'description': instance.description,
  'image': instance.image,
  'stock': instance.stock,
  'brand': instance.brand,
  'category': instance.category,
  'discount': ?instance.discount,
};
