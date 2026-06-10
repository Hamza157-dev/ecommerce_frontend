import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';

part 'order_state.freezed.dart';

@freezed
class OrderState with _$OrderState {
  const factory OrderState.initial() = OrderInitial;

  const factory OrderState.loading() = OrderLoading;

  const factory OrderState.loaded({required List<OrderEntity> orders}) =
      OrderLoaded;

  const factory OrderState.error({required String message}) = OrderError;

  const factory OrderState.success({String? message}) = OrderSuccess;
}
