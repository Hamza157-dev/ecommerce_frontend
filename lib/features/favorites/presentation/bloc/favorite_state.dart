import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_state.freezed.dart';

@freezed
class FavoriteState with _$FavoriteState {
  const factory FavoriteState.initial() = FavoriteInitial;

  const factory FavoriteState.loading() = FavoriteLoading;

  const factory FavoriteState.loaded({required List<String> favoriteProductIds}) =
      FavoriteLoaded;

  const factory FavoriteState.error({required String message}) = FavoriteError;

  const factory FavoriteState.success({String? message}) = FavoriteSuccess;

  const factory FavoriteState.checked({
    required String productId,
    required bool isFavorited,
  }) = FavoriteChecked;
}
