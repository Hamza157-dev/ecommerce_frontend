import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_event.freezed.dart';

@freezed
class OrderEvent with _$OrderEvent {
  const factory OrderEvent.getOrders() = GetOrdersEvent;
  const factory OrderEvent.cancelOrder({required String orderId}) =
      CancelOrderEvent;
}
