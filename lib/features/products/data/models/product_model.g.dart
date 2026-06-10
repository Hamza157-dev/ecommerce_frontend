// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: json['id'] as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  color: json['color'] as String,
  size: (json['size'] as List<dynamic>).map((e) => e as String).toList(),
  description: json['description'] as String?,
  image: (json['image'] as List<dynamic>).map((e) => e as String).toList(),
  category: json['category'] as String,
  stock: (json['stock'] as num).toInt(),
  brand: json['brand'] as String,
  rating: (json['rating'] as num).toDouble(),
  salesCount: (json['salesCount'] as num).toInt(),
  favoriteCount: (json['favoriteCount'] as num).toInt(),
  discount: json['discount'] == null
      ? null
      : DiscountModel.fromJson(json['discount'] as Map<String, dynamic>),
  owner: json['owner'] as String,
  isActive: json['isActive'] as bool,
  lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'color': instance.color,
      'size': instance.size,
      'description': ?instance.description,
      'image': instance.image,
      'category': instance.category,
      'stock': instance.stock,
      'brand': instance.brand,
      'rating': instance.rating,
      'salesCount': instance.salesCount,
      'favoriteCount': instance.favoriteCount,
      'discount': ?instance.discount,
      'owner': instance.owner,
      'isActive': instance.isActive,
      'lowStockThreshold': instance.lowStockThreshold,
    };
