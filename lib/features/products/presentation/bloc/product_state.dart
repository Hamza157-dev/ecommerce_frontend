import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';

part 'product_state.freezed.dart';

@freezed
class ProductState with _$ProductState {
  const factory ProductState.initial() = ProductInitial;

  const factory ProductState.loading() = ProductLoading;

  const factory ProductState.loaded({required List<ProductEntity> products}) =
      ProductLoaded;

  const factory ProductState.productLoaded({required ProductEntity product}) =
      ProductLoadedById;

  const factory ProductState.error({required String message}) = ProductError;
}
