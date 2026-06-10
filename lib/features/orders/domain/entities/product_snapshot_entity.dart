
import 'package:equatable/equatable.dart';

class ProductSnapshotEntity extends Equatable {
  final String name;
  final String? description;
  final List<String> image;
  final String category;
  final String brand;

  const ProductSnapshotEntity({
    required this.name,
    this.description,
    required this.image,
    required this.category,
    required this.brand,
  });

  @override
  List<Object?> get props => [name, description, image, category, brand];
}