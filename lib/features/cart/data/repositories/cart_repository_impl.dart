import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:ecommerce_user/features/cart/data/models/cart_model.dart';
import 'package:ecommerce_user/features/cart/data/models/checkout_request.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_item_entity.dart';
import 'package:ecommerce_user/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecommerce_user/features/orders/data/models/order_model.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_item_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/product_snapshot_entity.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CartRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  /// Checks network connectivity and throws if not connected
  Future<void> _checkNetworkConnection() async {
    if (!await networkInfo.isConnected) {
      throw const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }
  }

  /// Wraps async operations with error handling
  Future<T> _executeWithErrorHandling<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(type: ApiErrorType.unknown, message: e.toString());
    }
  }

  @override
  Future<CartEntity> getCart() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final cartModel = await remoteDataSource.getCart();
      return _mapCartModelToEntity(cartModel);
    });
  }

  @override
  Future<CartEntity> addToCart(
    String productId,
    int quantity,
    String? selectedSize,
    String? selectedColor,
  ) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final cartModel = await remoteDataSource.addToCart(
        productId,
        quantity,
        selectedSize,
        selectedColor,
      );
      return _mapCartModelToEntity(cartModel);
    });
  }

  @override
  Future<CartEntity> updateCartItem(String productId, int quantity) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final cartModel =
          await remoteDataSource.updateCartItem(productId, quantity);
      return _mapCartModelToEntity(cartModel);
    });
  }

  @override
  Future<CartEntity> removeFromCart(String productId) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final cartModel = await remoteDataSource.removeFromCart(productId);
      return _mapCartModelToEntity(cartModel);
    });
  }

  @override
  Future<OrderEntity> checkout(CheckoutRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final orderModel = await remoteDataSource.checkout(request);
      return _mapOrderModelToEntity(orderModel);
    });
  }

  CartEntity _mapCartModelToEntity(CartModel cartModel) {
    return CartEntity(
      id: cartModel.id,
      userId: cartModel.userId,
      items: cartModel.items
          .map(
            (item) => CartItemEntity(
              id: item.id,
              productId: item.productId,
              quantity: item.quantity,
              selectedSize: item.selectedSize,
              selectedColor: item.selectedColor,
            ),
          )
          .toList(),
      status: cartModel.status,
      createdAt: cartModel.createdAt,
      updatedAt: cartModel.updatedAt,
    );
  }

  OrderEntity _mapOrderModelToEntity(OrderModel model) {
    return OrderEntity(
      id: model.id,
      userId: model.userId,
      items: model.items
          .map(
            (item) => OrderItemEntity(
              id: item.id,
              productId: item.productId,
              quantity: item.quantity,
              selectedSize: item.selectedSize,
              selectedColor: item.selectedColor,
              priceAtPurchase: item.priceAtPurchase,
              productSnapshot: ProductSnapshotEntity(
                name: item.productSnapshot.name,
                description: item.productSnapshot.description,
                image: item.productSnapshot.image,
                category: item.productSnapshot.category,
                brand: item.productSnapshot.brand,
              ),
            ),
          )
          .toList(),
      status: model.status,
      paymentMethod: model.paymentMethod,
      shippingAddress: model.shippingAddress,
      shippingPrice: model.shippingPrice,
      tax: model.tax,
      discount: model.discount,
      totalPrice: model.totalPrice,
      finalTotal: model.finalTotal,
      trackingNumber: model.trackingNumber,
      orderNotes: model.orderNotes,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
