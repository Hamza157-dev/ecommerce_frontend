import 'package:json_annotation/json_annotation.dart';

part 'product_snapshot_model.g.dart';

@JsonSerializable()
class ProductSnapshotModel {
  final String name;
  final String? description;
  final List<String> image;
  final String category;
  final String brand;

  const ProductSnapshotModel({
    required this.name,
    this.description,
    required this.image,
    required this.category,
    required this.brand,
  });

  factory ProductSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$ProductSnapshotModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSnapshotModelToJson(this);
}