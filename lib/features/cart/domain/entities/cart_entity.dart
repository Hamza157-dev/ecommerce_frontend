import 'package:equatable/equatable.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_item_entity.dart';

class CartEntity extends Equatable {
  final String id;
  final String userId;
  final List<CartItemEntity> items;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CartEntity({
    required this.id,
    required this.userId,
    required this.items,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, userId, items, status, createdAt, updatedAt];
}
