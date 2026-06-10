
import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/error/error_mapper.dart';
import 'package:ecommerce_user/features/products/data/models/create_product_request.dart';
import 'package:ecommerce_user/features/products/data/models/product_model.dart';
import 'package:ecommerce_user/features/products/data/models/update_product_request.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(String id);
  Future<ProductModel> createProduct(CreateProductRequest request);
  Future<ProductModel> updateProduct(String id, UpdateProductRequest request);
  Future<void> deleteProduct(String id);
  Future<List<ProductModel>> getProviderProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dioClient.get(ApiEndPoints.products);
      final List<dynamic> data = response.data as List<dynamic>? ?? [];
      return data
          .map(
            (json) =>
                ProductModel.fromJson(json as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await dioClient.get(ApiEndPoints.productById(id));
      return ProductModel.fromJson(
        response.data as Map<String, dynamic>? ?? {},
      );
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ProductModel> createProduct(CreateProductRequest request) async {
    try {
      final response = await dioClient.post(
        ApiEndPoints.createProduct,
        data: request.toJson(),
      );
      final Map<String, dynamic> data =
          response.data as Map<String, dynamic>? ?? {};
      return ProductModel.fromJson(data);
    } on DioException catch (e) {
      //TODO: Add snackbar to show error message
      //  final message = e.response?.data['message'] ?? 'Something went wrong'; 
      //  print(message);  
         throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<ProductModel> updateProduct(
    String id,
    UpdateProductRequest request,
  ) async {
    try {
      final response = await dioClient.put(
        ApiEndPoints.updateProduct(id),
        data: request.toJson(),
      );
      final Map<String, dynamic> data =
          response.data['product'] as Map<String, dynamic>? ??
          response.data as Map<String, dynamic>? ??
          {};
      return ProductModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      await dioClient.delete(ApiEndPoints.deleteProduct(id));
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }

  @override
  Future<List<ProductModel>> getProviderProducts() async {
    try {
      final response = await dioClient.get(ApiEndPoints.productsMeList);
      final List<dynamic> data = response.data as List<dynamic>? ?? [];
      return data
          .map(
            (json) =>
                ProductModel.fromJson(json as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
