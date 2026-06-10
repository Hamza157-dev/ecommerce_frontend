import 'package:equatable/equatable.dart';
import 'package:ecommerce_user/core/services/user_role.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String name;
  final List<String> address;
  final String phone;
  final UserRole role;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.address,
    required this.phone,
    required this.role,
  });

  /// Check if user is a service provider
  bool get isServiceProvider => role.isServiceProvider;

  /// Check if user is a user
  bool get isUser => role.isUser;

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    address,
    phone,
    role,
  ];
}
