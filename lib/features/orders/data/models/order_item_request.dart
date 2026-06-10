import 'package:ecommerce_user/features/orders/data/models/product_snapshot_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_item_request.g.dart';

@JsonSerializable()
class OrderItemRequest {
  final String productId;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final double priceAtPurchase;
  final ProductSnapshotModel productSnapshot;

  const OrderItemRequest({
    required this.productId,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
    required this.priceAtPurchase,
    required this.productSnapshot,
  });

  factory OrderItemRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderItemRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemRequestToJson(this);
}
