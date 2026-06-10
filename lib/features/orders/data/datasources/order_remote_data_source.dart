import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/orders/data/models/update_order_status_request.dart';
import 'package:ecommerce_user/features/orders/data/models/create_order_request.dart';
import 'package:ecommerce_user/features/orders/data/models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> createOrder(CreateOrderRequest request);
  Future<OrderModel> cancelOrder(String id);
  Future<List<OrderModel>> getProviderOrders();
  Future<OrderModel> getOrderById(String id);
  Future<OrderModel> updateOrder(String id, UpdateOrderStatusRequest request);
  Future<Uint8List> getOrderInvoice(String id);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final DioClient dioClient;

  OrderRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final response = await dioClient.get(ApiEndPoints.myOrders);
      final data = response.data as Map<String, dynamic>?;
      final List<dynamic> items =
          data?['orders'] as List<dynamic>? ?? [];
      return items
          .map(
            (json) => OrderModel.fromJson(json as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<OrderModel> createOrder(CreateOrderRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.myOrders,
        data: request.toJson(),
      );
      return OrderModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<OrderModel> cancelOrder(String id) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.cancelOrder(id),
      );
      // Backend: orderResponse(order, 'Order cancelled successfully') → order at top level + message
      final data = response.data as Map<String, dynamic>;
      return OrderModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<List<OrderModel>> getProviderOrders() async {
    try {
      final response = await dioClient.get(ApiEndPoints.providerOrders);
      final data = response.data as Map<String, dynamic>?;
      final List<dynamic> items =
          data?['orders'] as List<dynamic>? ?? [];
      return items
          .map(
            (json) => OrderModel.fromJson(json as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<OrderModel> getOrderById(String id) async {
    try {
      final response = await dioClient.get(ApiEndPoints.orderById(id));
      final Map<String, dynamic> data =
          response.data as Map<String, dynamic>? ?? {};
      return OrderModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<OrderModel> updateOrder(
    String id,
    UpdateOrderStatusRequest request,
  ) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.orderById(id),
        data: request.toJson(),
      );
      final Map<String, dynamic> data =
          response.data as Map<String, dynamic>? ?? {};
      return OrderModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<Uint8List> getOrderInvoice(String id) async {
    try {
      final response = await dioClient.get<List<int>>(
        ApiEndPoints.orderInvoice(id),
        options: Options(responseType: ResponseType.bytes),
      );
      final data = response.data;
      if (data == null || data.isEmpty) {
        throw Exception('Invoice not available');
      }
      return Uint8List.fromList(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
