import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_event.freezed.dart';

@freezed
class FavoriteEvent with _$FavoriteEvent {
  const factory FavoriteEvent.getFavorites() = GetFavoritesEvent;
  const factory FavoriteEvent.addToFavorites({required String productId}) =
      AddToFavoritesEvent;
  const factory FavoriteEvent.removeFromFavorites({required String productId}) =
      RemoveFromFavoritesEvent;
  const factory FavoriteEvent.checkFavorite({required String productId}) =
      CheckFavoriteEvent;
}
