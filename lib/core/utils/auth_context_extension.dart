import 'package:flutter/material.dart';
import 'package:ecommerce_user/core/di/injection_container.dart';
import 'package:ecommerce_user/core/services/auth_service.dart';
import 'package:ecommerce_user/core/services/user_role.dart';

/// Extension on BuildContext to easily access authentication and role information
extension AuthContextExtension on BuildContext {
  /// Get the AuthService instance
  AuthService get authService => sl<AuthService>();

  /// Check if user is authenticated (synchronous)
  bool get isAuthenticated => authService.isAuthenticated;

  /// Check if current user is a service provider (async)
  Future<bool> isServiceProvider() => authService.isServiceProvider();

  /// Check if current user is a user (async)
  Future<bool> isUser() => authService.isUser();

  /// Get current user role (async)
  Future<UserRole?> getCurrentRole() => authService.getCurrentRole();

  /// Check if user has a specific role (async)
  Future<bool> hasRole(UserRole role) => authService.hasRole(role);
}
