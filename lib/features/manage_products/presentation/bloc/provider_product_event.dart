import 'package:ecommerce_user/features/products/data/models/create_product_request.dart';
import 'package:ecommerce_user/features/products/data/models/update_product_request.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_product_event.freezed.dart';

@freezed
abstract class ProviderProductEvent with _$ProviderProductEvent {
  const factory ProviderProductEvent.loadAllProducts() =
      LoadAllProducts;
  const factory ProviderProductEvent.loadProductById({required String id}) =
      LoadProductById;
  const factory ProviderProductEvent.createProduct({
    required CreateProductRequest request,
  }) = CreateProduct;
  const factory ProviderProductEvent.updateProduct({
    required String id,
    required UpdateProductRequest request,
  }) = UpdateProduct;
  const factory ProviderProductEvent.deleteProduct({required String id}) =
      DeleteProduct;
}
