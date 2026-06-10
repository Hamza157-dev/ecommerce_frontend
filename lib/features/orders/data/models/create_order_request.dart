import 'package:ecommerce_user/features/orders/data/models/order_item_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_order_request.g.dart';


@JsonSerializable()
class CreateOrderRequest {
  final List<OrderItemRequest> items;
  final String paymentMethod;
  final String shippingAddress;
  final double shippingPrice;
  final double tax;
  final double discount;
  final double totalPrice;
  final double finalTotal;
  final String? orderNotes;

  const CreateOrderRequest({
    required this.items,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.shippingPrice,
    required this.tax,
    required this.discount,
    required this.totalPrice,
    required this.finalTotal,
    this.orderNotes,
  });

  factory CreateOrderRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateOrderRequestToJson(this);
}
