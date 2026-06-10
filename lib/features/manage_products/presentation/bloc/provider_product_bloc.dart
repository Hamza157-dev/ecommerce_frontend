import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:ecommerce_user/features/products/domain/repositories/product_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_event.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_state.dart';

class ProviderProductBloc extends Bloc<ProviderProductEvent, ProviderProductState> {
  final ProductRepository productRepository;
  final ErrorDisplayService errorDisplayService;

  ProviderProductBloc({
    required this.productRepository,
    required this.errorDisplayService,
  }) : super(const ProviderProductState.initial()) {
    on<LoadAllProducts>(_onLoadAllProducts);
    on<LoadProductById>(_onLoadProductById);
    on<CreateProduct>(_onCreateProduct);
    on<UpdateProduct>(_onUpdateProduct);
    on<DeleteProduct>(_onDeleteProduct);
  }

  Future<void> _onLoadAllProducts(
    LoadAllProducts event,
    Emitter<ProviderProductState> emit,
  ) async {
    emit(const ProviderProductState.loading());

    try {
      final products = await productRepository.getProviderProducts();
      emit(ProviderProductState.productsLoaded(products: products));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onLoadProductById(
    LoadProductById event,
    Emitter<ProviderProductState> emit,
  ) async {
    emit(const ProviderProductState.loading());

    try {
      final product = await productRepository.getProductById(event.id);
      emit(ProviderProductState.productLoaded(product: product));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onCreateProduct(
    CreateProduct event,
    Emitter<ProviderProductState> emit,
  ) async {
    emit(const ProviderProductState.loading());

    try {
      final product = await productRepository.createProduct(event.request);
      emit(ProviderProductState.productCreated(product: product));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onUpdateProduct(
    UpdateProduct event,
    Emitter<ProviderProductState> emit,
  ) async {
    emit(const ProviderProductState.loading());

    try {
      final product = await productRepository.updateProduct(
        event.id,
        event.request,
      );
      emit(ProviderProductState.productUpdated(product: product));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onDeleteProduct(
    DeleteProduct event,
    Emitter<ProviderProductState> emit,
  ) async {
    emit(const ProviderProductState.loading());

    try {
      await productRepository.deleteProduct(event.id);
      emit(const ProviderProductState.productDeleted());
    } catch (e) {
      errorDisplayService.showError(e);
      emit(ProviderProductState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
