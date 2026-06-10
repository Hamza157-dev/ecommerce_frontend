/// User roles in the system
/// 
/// Note: Guest users are handled on the frontend side and don't have a backend role
enum UserRole {
  /// Service provider role - can manage products and orders
  serviceProvider('service_provider'),
  
  /// User role - regular user who can place orders
  user('user');

  final String value;

  const UserRole(this.value);

  /// Create UserRole from string value (from JWT or API)
  static UserRole fromString(String? role) {
    if (role == null || role.isEmpty) {
      return UserRole.user; // Default to user if role is missing
    }

    switch (role.toLowerCase()) {
      case 'service_provider':
        return UserRole.serviceProvider;
      case 'user':
        return UserRole.user;
      default:
        return UserRole.user; // Default fallback
    }
  }

  /// Check if user is a service provider
  bool get isServiceProvider => this == UserRole.serviceProvider;

  /// Check if user is a user
  bool get isUser => this == UserRole.user;
}
