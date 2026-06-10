import 'package:json_annotation/json_annotation.dart';

part 'update_review_request.g.dart';

@JsonSerializable()
class UpdateReviewRequest {
  @JsonKey(includeIfNull: false)
  final int? rating;
  @JsonKey(includeIfNull: false)
  final String? comment;

  const UpdateReviewRequest({
    this.rating,
    this.comment,
  });

  factory UpdateReviewRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateReviewRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateReviewRequestToJson(this);
}
