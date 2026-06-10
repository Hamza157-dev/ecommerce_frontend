import 'package:ecommerce_user/features/cart/data/models/checkout_request.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';

abstract class CartRepository {
  Future<CartEntity> getCart();
  Future<CartEntity> addToCart(
    String productId,
    int quantity,
    String? selectedSize,
    String? selectedColor,
  );
  Future<CartEntity> updateCartItem(String productId, int quantity);
  Future<CartEntity> removeFromCart(String productId);
  Future<OrderEntity> checkout(CheckoutRequest request);
}
