import 'package:json_annotation/json_annotation.dart';
import 'package:ecommerce_user/features/orders/data/models/order_item_model.dart';

part 'order_model.g.dart';

@JsonSerializable()
class OrderModel {
  final String id;
  final String userId;
  final List<OrderItemModel> items;
  final String status;
  final String paymentMethod;
  final String shippingAddress;
  final double shippingPrice;
  final double tax;
  final double discount;
  final double totalPrice;
  final double finalTotal;
  final String? trackingNumber;
  final String? orderNotes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.status,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.shippingPrice,
    required this.tax,
    required this.discount,
    required this.totalPrice,
    required this.finalTotal,
    this.trackingNumber,
    this.orderNotes,
    this.createdAt,
    this.updatedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}
