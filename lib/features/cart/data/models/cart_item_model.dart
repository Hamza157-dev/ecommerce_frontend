import 'package:json_annotation/json_annotation.dart';

part 'cart_item_model.g.dart';

@JsonSerializable()
class CartItemModel {
  final String? id; // Optional since cart items might not always have _id
  final String productId;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;

  const CartItemModel({
    this.id,
    required this.productId,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);
}
