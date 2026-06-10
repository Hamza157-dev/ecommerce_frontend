import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_product_state.freezed.dart';

@freezed
class ProviderProductState with _$ProviderProductState {
  const factory ProviderProductState.initial() = ProductInitial;

  const factory ProviderProductState.loading() = ProductLoading;

  const factory ProviderProductState.productsLoaded({
    required List<ProductEntity> products,
  }) = ProductsLoaded;

  const factory ProviderProductState.productLoaded({required ProductEntity product}) =
      ProductLoaded;

  const factory ProviderProductState.productCreated({required ProductEntity product}) =
      ProductCreated;

  const factory ProviderProductState.productUpdated({required ProductEntity product}) =
      ProductUpdated;

  const factory ProviderProductState.productDeleted() = ProductDeleted;

  const factory ProviderProductState.error({required String message}) = ProductError;
}
