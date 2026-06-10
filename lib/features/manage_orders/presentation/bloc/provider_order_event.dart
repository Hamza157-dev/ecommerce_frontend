import 'package:ecommerce_user/features/orders/data/models/update_order_status_request.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_order_event.freezed.dart';

@freezed
abstract class ProviderOrderEvent with _$ProviderOrderEvent {
  const factory ProviderOrderEvent.loadMyOrders() = LoadMyOrders;
  const factory ProviderOrderEvent.loadOrderById({required String id}) = LoadOrderById;
  const factory ProviderOrderEvent.updateOrderStatus({
    required String id,
    required UpdateOrderStatusRequest request,
  }) = UpdateOrderStatus;
}
