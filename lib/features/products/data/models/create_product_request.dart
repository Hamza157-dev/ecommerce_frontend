import 'package:json_annotation/json_annotation.dart';
import 'discount_model.dart';

part 'create_product_request.g.dart';

@JsonSerializable(includeIfNull: false)
class CreateProductRequest {
  final String name;
  final double price;
  final String color;
  final List<String> size;
  final String description;
  final List<String> image;
  final int stock;
  final String brand;
  final String category;
  @JsonKey(includeIfNull: false)
  final DiscountModel? discount;

  const CreateProductRequest({
    required this.name,
    required this.price,
    required this.color,
    required this.size,
    required this.description,
    required this.image,
    required this.stock,
    required this.brand,
    required this.category,
    this.discount,
  });

  factory CreateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateProductRequestToJson(this);
}
