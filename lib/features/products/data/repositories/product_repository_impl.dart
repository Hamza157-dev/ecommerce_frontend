import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/features/products/data/datasources/product_remote_data_source.dart';
import 'package:ecommerce_user/features/products/data/models/create_product_request.dart';
import 'package:ecommerce_user/features/products/data/models/product_model.dart';
import 'package:ecommerce_user/features/products/data/models/update_product_request.dart';
import 'package:ecommerce_user/features/products/domain/entities/discount_entity.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:ecommerce_user/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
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
  Future<List<ProductEntity>> getProducts() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final models = await remoteDataSource.getProducts();
      return models.map((model) => _mapModelToEntity(model)).toList();
    });
  }

  @override
  Future<ProductEntity> getProductById(String id) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.getProductById(id);
      return _mapModelToEntity(model);
    });
  }
   @override
  Future<ProductEntity> createProduct(CreateProductRequest request) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.createProduct(request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<ProductEntity> updateProduct(
    String id,
    UpdateProductRequest request,
  ) async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final model = await remoteDataSource.updateProduct(id, request);
      return _mapModelToEntity(model);
    });
  }

  @override
  Future<void> deleteProduct(String id) async {
    await _checkNetworkConnection();
    await _executeWithErrorHandling(() async {
      await remoteDataSource.deleteProduct(id);
    });
  }

  @override
  Future<List<ProductEntity>> getProviderProducts() async {
    await _checkNetworkConnection();
    return _executeWithErrorHandling(() async {
      final models = await remoteDataSource.getProviderProducts();
      return models.map((model) => _mapModelToEntity(model)).toList();
    });
  }

  static const _defaultDiscount = DiscountEntity(
    isActive: false,
    discountPercentage: 0,
    discountStartDate: null,
    discountEndDate: null,
  );

  ProductEntity _mapModelToEntity(ProductModel model) {
    final discount = model.discount;
    return ProductEntity(
      id: model.id,
      name: model.name,
      price: model.price,
      color: model.color,
      size: model.size,
      description: model.description,
      image: model.image,
      category: model.category,
      stock: model.stock,
      brand: model.brand,
      rating: model.rating,
      salesCount: model.salesCount,
      favoriteCount: model.favoriteCount,
      discount: discount != null
          ? DiscountEntity(
              isActive: discount.isActive,
              discountPercentage: discount.discountPercentage,
              discountStartDate: discount.discountStartDate,
              discountEndDate: discount.discountEndDate,
            )
          : _defaultDiscount,
      owner: model.owner,
      isActive: model.isActive,
      lowStockThreshold: model.lowStockThreshold,
    );
  }
}
