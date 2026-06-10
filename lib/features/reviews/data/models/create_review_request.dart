import 'package:json_annotation/json_annotation.dart';

part 'create_review_request.g.dart';

@JsonSerializable()
class CreateReviewRequest {
  final String productId;
  final String orderId;
  final int rating;
  @JsonKey(includeIfNull: false)
  final String? comment;

  const CreateReviewRequest({
    required this.productId,
    required this.orderId,
    required this.rating,
    this.comment,
  });

  factory CreateReviewRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateReviewRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateReviewRequestToJson(this);
}
