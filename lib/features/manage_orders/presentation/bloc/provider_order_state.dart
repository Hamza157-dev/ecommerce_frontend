import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_order_state.freezed.dart';

@freezed
class ProviderOrderState with _$ProviderOrderState {
  const factory ProviderOrderState.initial() = OrderInitial;

  const factory ProviderOrderState.loading() = OrderLoading;

  const factory ProviderOrderState.ordersLoaded({required List<OrderEntity> orders}) =
      OrdersLoaded;

  const factory ProviderOrderState.orderLoaded({required OrderEntity order}) =
      OrderLoaded;

  const factory ProviderOrderState.orderUpdated({required OrderEntity order}) =
      OrderUpdated;

  const factory ProviderOrderState.error({required String message}) = OrderError;
}
