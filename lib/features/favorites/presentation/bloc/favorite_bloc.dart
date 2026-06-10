import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/features/favorites/domain/repositories/favorite_repository.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_event.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository favoriteRepository;
  final ErrorDisplayService errorDisplayService;

  FavoriteBloc(this.favoriteRepository, this.errorDisplayService) : super(const FavoriteState.initial()) {
    on<GetFavoritesEvent>(_onGetFavorites);
    on<AddToFavoritesEvent>(_onAddToFavorites);
    on<RemoveFromFavoritesEvent>(_onRemoveFromFavorites);
    on<CheckFavoriteEvent>(_onCheckFavorite);
  }

  Future<void> _onGetFavorites(
    GetFavoritesEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(const FavoriteState.loading());

    try {
      final favoriteProductIds = await favoriteRepository.getFavorites();
      emit(FavoriteState.loaded(favoriteProductIds: favoriteProductIds));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(FavoriteState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onAddToFavorites(
    AddToFavoritesEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      await favoriteRepository.addToFavorites(event.productId);
      emit(const FavoriteState.success(message: 'Added to favorites'));

      // Reload favorites list
      final favoriteProductIds = await favoriteRepository.getFavorites();
      emit(FavoriteState.loaded(favoriteProductIds: favoriteProductIds));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(FavoriteState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onRemoveFromFavorites(
    RemoveFromFavoritesEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      await favoriteRepository.removeFromFavorites(event.productId);
      emit(const FavoriteState.success(message: 'Removed from favorites'));

      // Reload favorites list
      final favoriteProductIds = await favoriteRepository.getFavorites();
      emit(FavoriteState.loaded(favoriteProductIds: favoriteProductIds));
    } catch (e) {
      errorDisplayService.showError(e);
      emit(FavoriteState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }

  Future<void> _onCheckFavorite(
    CheckFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      final isFavorited = await favoriteRepository.checkFavorite(
        event.productId,
      );
      emit(
        FavoriteState.checked(
          productId: event.productId,
          isFavorited: isFavorited,
        ),
      );
    } catch (e) {
      errorDisplayService.showError(e);
      emit(FavoriteState.error(message: e is ApiException ? e.message : e.toString()));
    }
  }
}
