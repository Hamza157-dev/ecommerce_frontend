// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateReviewRequest _$UpdateReviewRequestFromJson(Map<String, dynamic> json) =>
    UpdateReviewRequest(
      rating: (json['rating'] as num?)?.toInt(),
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$UpdateReviewRequestToJson(
  UpdateReviewRequest instance,
) => <String, dynamic>{
  'rating': ?instance.rating,
  'comment': ?instance.comment,
};
