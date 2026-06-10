import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/orders/domain/repositories/order_repository.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_event.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository orderRepository;
  final ErrorDisplayService errorDisplayService;

  OrderBloc(this.orderRepository, this.errorDisplayService) : super(const OrderState.initial()) {
    on<GetOrdersEvent>(_onGetOrders);
    on<CancelOrderEvent>(_onCancelOrder);
  }

  Future<void> _onGetOrders(
    GetOrdersEvent event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderState.loading());

    try {
      final orders = await orderRepository.getOrders();
      emit(OrderState.loaded(orders: orders));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(OrderState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onCancelOrder(
    CancelOrderEvent event,
    Emitter<OrderState> emit,
  ) async {
    try {
      await orderRepository.cancelOrder(event.orderId);
      emit(const OrderState.success(message: 'Order cancelled successfully'));

      // Refresh orders list after cancellation
      final orders = await orderRepository.getOrders();
      emit(OrderState.loaded(orders: orders));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(OrderState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
