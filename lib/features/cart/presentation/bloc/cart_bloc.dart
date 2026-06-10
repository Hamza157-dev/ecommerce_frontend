import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository cartRepository;
  final ErrorDisplayService errorDisplayService;

  CartBloc(this.cartRepository, this.errorDisplayService) : super(const CartState.initial()) {
    on<GetCartEvent>(_onGetCart);
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartItemEvent>(_onUpdateCartItem);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<CheckoutEvent>(_onCheckout);
  }

  Future<void> _onGetCart(
    GetCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartState.loading());

    try {
      final cart = await cartRepository.getCart();
      emit(CartState.loaded(cart: cart));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(CartState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartState.loading());

    try {
      final cart = await cartRepository.addToCart(
        event.productId,
        event.quantity,
        event.selectedSize,
        event.selectedColor,
      );
      emit(CartState.loaded(cart: cart));
      emit(const CartState.success(message: 'Item added to cart'));
      // Reload cart to get updated state
      final updatedCart = await cartRepository.getCart();
      emit(CartState.loaded(cart: updatedCart));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(CartState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onUpdateCartItem(
    UpdateCartItemEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartState.loading());

    try {
      final cart =
          await cartRepository.updateCartItem(event.productId, event.quantity);
      emit(CartState.loaded(cart: cart));
      emit(const CartState.success(message: 'Cart updated'));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(CartState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartState.loading());

    try {
      final cart = await cartRepository.removeFromCart(event.productId);
      emit(CartState.loaded(cart: cart));
      emit(const CartState.success(message: 'Item removed from cart'));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(CartState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onCheckout(
    CheckoutEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(const CartState.loading());

    try {
      final order = await cartRepository.checkout(event.request);
      emit(CartState.checkoutSuccess(order: order));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(CartState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
