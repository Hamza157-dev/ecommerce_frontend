import 'package:ecommerce_user/features/products/data/models/discount_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String color;
  final List<String> size;
  @JsonKey(includeIfNull: false)
  final String? description;
  final List<String> image;
  final String category;
  final int stock;
  final String brand;
  final double rating;
  final int salesCount;
  final int favoriteCount;
  @JsonKey(includeIfNull: false)
  final DiscountModel? discount;
  final String owner;
  final bool isActive;
  final int lowStockThreshold;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.color,
    required this.size,
    this.description,
    required this.image,
    required this.category,
    required this.stock,
    required this.brand,
    required this.rating,
    required this.salesCount,
    required this.favoriteCount,
    this.discount,
    required this.owner,
    required this.isActive,
    required this.lowStockThreshold,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
