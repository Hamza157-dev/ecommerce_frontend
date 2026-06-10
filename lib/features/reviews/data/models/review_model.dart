import 'package:json_annotation/json_annotation.dart';

part 'review_model.g.dart';

/// Extracts id as String from API: either a plain string id or a populated object like { id: '...', name: '...' }.
String _idFromJson(dynamic value) {
  if (value == null) return '';
  if (value is String) return value;
  if (value is Map) return (value['id'] ?? value['_id'])?.toString() ?? '';
  return value.toString();
}

@JsonSerializable()
class ReviewModel {
  final String id;
  @JsonKey(fromJson: _idFromJson)
  final String userId;
  @JsonKey(fromJson: _idFromJson)
  final String productId;
  @JsonKey(fromJson: _idFromJson)
  final String orderId;
  final int rating;
  @JsonKey(includeIfNull: false)
  final String? comment;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ReviewModel({
    required this.id,
    required this.userId,
    required this.productId,
    required this.orderId,
    required this.rating,
    this.comment,
    this.createdAt,
    this.updatedAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
