import 'package:ecommerce_user/features/orders/data/models/product_snapshot_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_item_model.g.dart';



@JsonSerializable()
class OrderItemModel {
  @JsonKey(name: '_id')
  final String? id;
  final String productId;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final double priceAtPurchase;
  final ProductSnapshotModel productSnapshot;

  const OrderItemModel({
    this.id,
    required this.productId,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
    required this.priceAtPurchase,
    required this.productSnapshot,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemModelToJson(this);
}
