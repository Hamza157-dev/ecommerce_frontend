import 'package:ecommerce_user/features/products/data/models/create_product_request.dart';
import 'package:ecommerce_user/features/products/data/models/update_product_request.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';

abstract class ProductRepository {
  Future<List<ProductEntity>> getProducts();
  Future<ProductEntity> getProductById(String id);
  Future<ProductEntity> createProduct(CreateProductRequest request);
  Future<ProductEntity> updateProduct(String id, UpdateProductRequest request);
  Future<void> deleteProduct(String id);
  Future<List<ProductEntity>> getProviderProducts();
}
