import 'package:ecommerce_user/features/products/domain/entities/discount_entity.dart';
import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String color;
  final List<String> size;
  final String? description;
  final List<String> image;
  final String category;
  final int stock;
  final String brand;
  final double rating;
  final int salesCount;
  final int favoriteCount;
  final DiscountEntity discount;
  final String owner;
  final bool isActive;
  final int lowStockThreshold;
  const ProductEntity({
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
    required this.discount,
    required this.owner,
    required this.isActive,
    required this.lowStockThreshold,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    color,
    size,
    description,
    image,
    category,
    stock,
    brand,
    rating,
    salesCount,
    favoriteCount,
    discount,
    owner,
    isActive,
    lowStockThreshold,
  ];
}
