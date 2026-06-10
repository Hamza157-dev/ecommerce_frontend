// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoritesResponse _$FavoritesResponseFromJson(Map<String, dynamic> json) =>
    FavoritesResponse(
      productIds: (json['productIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FavoritesResponseToJson(FavoritesResponse instance) =>
    <String, dynamic>{'productIds': instance.productIds};

CheckFavoriteResponse _$CheckFavoriteResponseFromJson(
  Map<String, dynamic> json,
) => CheckFavoriteResponse(isFavorited: json['isFavorited'] as bool);

Map<String, dynamic> _$CheckFavoriteResponseToJson(
  CheckFavoriteResponse instance,
) => <String, dynamic>{'isFavorited': instance.isFavorited};

FavoriteActionResponse _$FavoriteActionResponseFromJson(
  Map<String, dynamic> json,
) => FavoriteActionResponse(
  message: json['message'] as String?,
  productId: json['productId'] as String?,
);

Map<String, dynamic> _$FavoriteActionResponseToJson(
  FavoriteActionResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'productId': ?instance.productId,
};
