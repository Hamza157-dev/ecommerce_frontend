import 'package:ecommerce_user/features/orders/domain/entities/product_snapshot_entity.dart';
import 'package:equatable/equatable.dart';


class OrderItemEntity extends Equatable {
  final String? id;
  final String productId;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final double priceAtPurchase;
  final ProductSnapshotEntity productSnapshot;

  const OrderItemEntity({
    this.id,
    required this.productId,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
    required this.priceAtPurchase,
    required this.productSnapshot,
  });

  @override
  List<Object?> get props => [
    id,
    productId,
    quantity,
    selectedSize,
    selectedColor,
    priceAtPurchase,
    productSnapshot,
  ];
}
