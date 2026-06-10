import 'package:ecommerce_user/core/services/user_role.dart';
import 'package:ecommerce_user/core/utils/auth_context_extension.dart';
import 'package:flutter/material.dart';

/// A widget that conditionally shows content based on user role.
/// 
/// The role check is cached to prevent unnecessary async operations
/// on every widget rebuild.
class RoleBasedWidget extends StatefulWidget {
  final UserRole requiredRole;
  final Widget child;
  final Widget? fallback;

  const RoleBasedWidget({
    super.key,
    required this.requiredRole,
    required this.child,
    this.fallback,
  });

  @override
  State<RoleBasedWidget> createState() => _RoleBasedWidgetState();
}

class _RoleBasedWidgetState extends State<RoleBasedWidget> {
  // Cache the Future so it's only created once, not on every build
  late final Future<bool> _roleCheckFuture;

  @override
  void initState() {
    super.initState();
    // Create the Future once when the widget is first created
    _roleCheckFuture = context.hasRole(widget.requiredRole);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      // Use the cached Future instead of creating a new one
      future: _roleCheckFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox.shrink(); // Or a loading indicator
        }

        final hasRequiredRole = snapshot.data ?? false;

        if (hasRequiredRole) {
          return widget.child;
        }

        return widget.fallback ?? const SizedBox.shrink();
      },
    );
  }
}
