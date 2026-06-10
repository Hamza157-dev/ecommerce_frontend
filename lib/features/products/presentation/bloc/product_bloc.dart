import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/products/domain/repositories/product_repository.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_event.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;
  final ErrorDisplayService errorDisplayService;

  ProductBloc(this.productRepository, this.errorDisplayService) : super(const ProductState.initial()) {
    on<GetProductsEvent>(_onGetProducts);
    on<GetProductByIdEvent>(_onGetProductById);
  }

  Future<void> _onGetProducts(
    GetProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductState.loading());

    try {
      final products = await productRepository.getProducts();
      emit(ProductState.loaded(products: products));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onGetProductById(
    GetProductByIdEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductState.loading());

    try {
      final product = await productRepository.getProductById(event.id);
      emit(ProductState.productLoaded(product: product));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
