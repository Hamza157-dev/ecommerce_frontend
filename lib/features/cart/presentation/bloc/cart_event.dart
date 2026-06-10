import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/cart/data/models/checkout_request.dart';

part 'cart_event.freezed.dart';

@freezed
class CartEvent with _$CartEvent {
  const factory CartEvent.getCart() = GetCartEvent;
  const factory CartEvent.addToCart({
    required String productId,
    required int quantity,
    String? selectedSize,
    String? selectedColor,
  }) = AddToCartEvent;
  /// Backend expects productId in path (PUT/DELETE /cart/items/:productId).
  const factory CartEvent.updateCartItem({
    required String productId,
    required int quantity,
  }) = UpdateCartItemEvent;
  const factory CartEvent.removeFromCart({required String productId}) =
      RemoveFromCartEvent;
  const factory CartEvent.checkout({
    required CheckoutRequest request,
  }) = CheckoutEvent;
}
