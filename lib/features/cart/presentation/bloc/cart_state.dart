import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';

part 'cart_state.freezed.dart';

@freezed
class CartState with _$CartState {
  const factory CartState.initial() = CartInitial;

  const factory CartState.loading() = CartLoading;

  const factory CartState.loaded({required CartEntity cart}) = CartLoaded;

  const factory CartState.error({required String message}) = CartError;

  const factory CartState.success({String? message}) = CartSuccess;

  const factory CartState.checkoutSuccess({
    required OrderEntity order,
  }) = CartCheckoutSuccess;
}
