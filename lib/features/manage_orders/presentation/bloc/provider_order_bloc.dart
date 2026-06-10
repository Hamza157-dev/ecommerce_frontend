import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:ecommerce_user/features/orders/domain/repositories/order_repository.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_event.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProviderOrderBloc extends Bloc<ProviderOrderEvent, ProviderOrderState> {
  final OrderRepository orderRepository;
  final ErrorDisplayService errorDisplayService;

  ProviderOrderBloc({
    required this.orderRepository,
    required this.errorDisplayService,
  }) : super(const ProviderOrderState.initial()) {
    on<LoadMyOrders>(_onLoadMyOrders);
    on<LoadOrderById>(_onLoadOrderById);
    on<UpdateOrderStatus>(_onUpdateOrderStatus);
  }

  Future<void> _onLoadMyOrders(
    LoadMyOrders event,
    Emitter<ProviderOrderState> emit,
  ) async {
    emit(const ProviderOrderState.loading());

    try {
      final orders = await orderRepository.getProviderOrders();
      emit(ProviderOrderState.ordersLoaded(orders: orders));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderOrderState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onLoadOrderById(
    LoadOrderById event,
    Emitter<ProviderOrderState> emit,
  ) async {
    emit(const ProviderOrderState.loading());

    try {
      final order = await orderRepository.getOrderById(event.id);
      emit(ProviderOrderState.orderLoaded(order: order));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderOrderState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onUpdateOrderStatus(
    UpdateOrderStatus event,
    Emitter<ProviderOrderState> emit,
  ) async {
    emit(const ProviderOrderState.loading());

    try {
      final order = await orderRepository.updateOrder(event.id, event.request);
      emit(ProviderOrderState.orderUpdated(order: order));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderOrderState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
