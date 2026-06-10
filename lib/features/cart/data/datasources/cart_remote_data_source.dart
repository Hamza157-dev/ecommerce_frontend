import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/cart/data/models/cart_model.dart';
import 'package:ecommerce_user/features/cart/data/models/checkout_request.dart';
import 'package:ecommerce_user/features/orders/data/models/order_model.dart';

abstract class CartRemoteDataSource {
  Future<CartModel> getCart();
  Future<CartModel> addToCart(
    String productId,
    int quantity,
    String? selectedSize,
    String? selectedColor,
  );
  Future<CartModel> updateCartItem(String productId, int quantity);
  Future<CartModel> removeFromCart(String productId);
  Future<OrderModel> checkout(CheckoutRequest request);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final DioClient dioClient;

  CartRemoteDataSourceImpl(this.dioClient);

  @override
  Future<CartModel> getCart() async {
    try {
      final response = await dioClient.get(ApiEndPoints.cart);
      final data = response.data as Map<String, dynamic>? ?? {};
      return CartModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<CartModel> addToCart(
    String productId,
    int quantity,
    String? selectedSize,
    String? selectedColor,
  ) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.addToCart,
        data: {
          'productId': productId,
          'quantity': quantity,
          if (selectedSize != null) 'selectedSize': selectedSize,
          if (selectedColor != null) 'selectedColor': selectedColor,
        },
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return CartModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<CartModel> updateCartItem(String productId, int quantity) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.updateCartItem(productId),
        data: {'quantity': quantity},
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return CartModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<CartModel> removeFromCart(String productId) async {
    try {
      final response = await dioClient.delete(
        ApiEndPoints.removeFromCart(productId),
      );
      final data = response.data as Map<String, dynamic>? ?? {};
      return CartModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<OrderModel> checkout(CheckoutRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.checkout,
        data: request.toJson(),
      );
      return OrderModel.fromJson(
        response.data as Map<String, dynamic>? ?? {},
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
