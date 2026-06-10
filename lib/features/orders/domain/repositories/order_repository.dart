import 'dart:typed_data';

import 'package:ecommerce_user/features/orders/data/models/create_order_request.dart';
import 'package:ecommerce_user/features/orders/data/models/update_order_status_request.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';

abstract class OrderRepository {
  Future<List<OrderEntity>> getOrders();
  Future<OrderEntity> createOrder(CreateOrderRequest request);
  Future<OrderEntity> cancelOrder(String id);
  Future<List<OrderEntity>> getProviderOrders();
  Future<OrderEntity> getOrderById(String id);
  Future<OrderEntity> updateOrder(String id, UpdateOrderStatusRequest request);
  Future<Uint8List> getOrderInvoice(String id);
}
