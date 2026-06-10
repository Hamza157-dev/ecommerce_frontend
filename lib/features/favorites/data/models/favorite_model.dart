import 'package:json_annotation/json_annotation.dart';

part 'favorite_model.g.dart';

/// Backend: favoriteIdsResponse(productIds, message) → { productIds, message? }.
@JsonSerializable()
class FavoritesResponse {
  final List<String> productIds;

  const FavoritesResponse({required this.productIds});

  factory FavoritesResponse.fromJson(Map<String, dynamic> json) =>
      _$FavoritesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FavoritesResponseToJson(this);
}

/// Backend: checkFavoriteService returns { isFavorited: boolean } only.
@JsonSerializable()
class CheckFavoriteResponse {
  final bool isFavorited;

  const CheckFavoriteResponse({required this.isFavorited});

  factory CheckFavoriteResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckFavoriteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CheckFavoriteResponseToJson(this);
}

/// Optional model for add/remove responses. Add returns full favorite; remove returns only { message }.
@JsonSerializable()
class FavoriteActionResponse {
  final String? message;
  @JsonKey(includeIfNull: false)
  final String? productId;

  const FavoriteActionResponse({this.message, this.productId});

  factory FavoriteActionResponse.fromJson(Map<String, dynamic> json) =>
      _$FavoriteActionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FavoriteActionResponseToJson(this);
}
