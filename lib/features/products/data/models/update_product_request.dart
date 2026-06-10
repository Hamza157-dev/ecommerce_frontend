import 'package:json_annotation/json_annotation.dart';
import 'discount_model.dart';

part 'update_product_request.g.dart';

@JsonSerializable(includeIfNull: false)
class UpdateProductRequest {
  @JsonKey(includeIfNull: false)
  final String? name;
  @JsonKey(includeIfNull: false)
  final double? price;
  @JsonKey(includeIfNull: false)
  final String? color;
  @JsonKey(includeIfNull: false)
  final List<String>? size;
  @JsonKey(includeIfNull: false)
  final String? description;
  @JsonKey(includeIfNull: false)
  final List<String>? image;
  @JsonKey(includeIfNull: false)
  final int? stock;
  @JsonKey(includeIfNull: false)
  final String? brand;
  @JsonKey(includeIfNull: false)
  final String? category;
  @JsonKey(includeIfNull: false)
  final DiscountModel? discount;
  @JsonKey(includeIfNull: false)
  final bool? isActive;

  const UpdateProductRequest({
    this.name,
    this.price,
    this.color,
    this.size,
    this.description,
    this.image,
    this.stock,
    this.brand,
    this.category,
    this.discount,
    this.isActive,
  });

  factory UpdateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProductRequestToJson(this);
}
