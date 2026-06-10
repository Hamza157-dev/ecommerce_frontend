import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final String? id;
  final String productId;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;

  const CartItemEntity({
    this.id,
    required this.productId,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
  });

  @override
  List<Object?> get props => [id, productId, quantity, selectedSize, selectedColor];
}
