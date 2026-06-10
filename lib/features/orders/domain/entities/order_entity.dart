import 'package:equatable/equatable.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_item_entity.dart';

class UserInfoEntity extends Equatable {
  final String id;
  final String fullName;
  final String email;

  const UserInfoEntity({
    required this.id,
    required this.fullName,
    required this.email,
  });

  @override
  List<Object?> get props => [id, fullName, email];
}

class OrderEntity extends Equatable {
  final String id;
  final String userId;
  final List<OrderItemEntity> items;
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
  final UserInfoEntity? user;

  const OrderEntity({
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
    this.user,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    items,
    status,
    paymentMethod,
    shippingAddress,
    shippingPrice,
    tax,
    discount,
    totalPrice,
    finalTotal,
    trackingNumber,
    orderNotes,
    createdAt,
    updatedAt,
  ];
}
