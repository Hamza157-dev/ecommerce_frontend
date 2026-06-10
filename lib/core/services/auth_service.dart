import 'package:ecommerce_user/core/services/user_role.dart';
import 'package:ecommerce_user/core/networking/interceptors/token_provider.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/core/networking/error/api_error_type.dart';
import 'package:ecommerce_user/core/networking/error/api_exception.dart';
import 'package:ecommerce_user/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecommerce_user/features/profile/domain/repositories/profile_repository.dart';

/// Global authentication service that manages user session state
/// This service maintains a global "isAuthenticated" state and handles
/// authentication checks, token refresh, and logout
class AuthService {
  final TokenProvider _tokenProvider;
  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  final NetworkInfo _networkInfo;

  bool _isAuthenticated = false;
  UserEntity? _currentUser;

  AuthService({
    required TokenProvider tokenProvider,
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
    required NetworkInfo networkInfo,
  })  : _tokenProvider = tokenProvider,
        _authRepository = authRepository,
        _profileRepository = profileRepository,
        _networkInfo = networkInfo;

  /// Get current authentication state
  bool get isAuthenticated => _isAuthenticated;

  /// Check if user has a valid refresh token stored
  Future<bool> hasRefreshToken() async {
    final refreshToken = await _tokenProvider.getRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }

  /// Check authentication status and attempt to refresh token if available
  /// Returns true if user is authenticated, false otherwise
  ///
  /// Handles offline scenarios: if no internet but tokens exist, allows offline access
  /// Only clears tokens on actual authentication failures (401, expired), not network errors
  Future<bool> checkAuthentication() async {
    // Check if refresh token exists
    if (!await hasRefreshToken()) {
      _isAuthenticated = false;
      return false;
    }

    // Check network connectivity first
    final isConnected = await _networkInfo.isConnected;

    // If no internet but tokens exist, allow offline access
    // Don't clear tokens - user might have valid tokens, just can't verify right now
    if (!isConnected) {
      _isAuthenticated = true;
      return true;
    }

    // Attempt to refresh token (only if we have internet)
    try {
      await _authRepository.refreshToken();

      // If refresh succeeds, user is authenticated - fetch current user so role
      // (e.g. service_provider) is available and provider tabs show on reopen
      _isAuthenticated = true;
      try {
        final user = await _profileRepository.getProfile();
        _currentUser = user;
      } catch (_) {
        // Keep authenticated; role-based UI may be limited until next full login
      }
      return true;
    } on ApiException catch (e) {
      // Only clear tokens on actual authentication failures
      // Network/timeout errors should not clear tokens
      if (e.type == ApiErrorType.unauthorized ||
          e.type == ApiErrorType.forbidden) {
        // Token is invalid or expired - clear tokens
        _isAuthenticated = false;
        await logout();
        return false;
      }

      // For network/timeout errors, allow offline access
      // User might have valid tokens, just can't verify right now
      _isAuthenticated = true;
      return true;
    } catch (e) {
      // Unknown error - be conservative and allow offline access
      // Don't clear tokens on unknown errors
      _isAuthenticated = true;
      return true;
    }
  }

  /// Set authentication state (called after successful login/register)
  Future<void> setAuthenticated({UserEntity? user}) async {
    _isAuthenticated = true;
    if (user != null) {
      _currentUser = user;
      } 
  }

  /// Get current user (cached or extracted from token)
  Future<UserEntity?> getCurrentUser() async {
    return _currentUser;
  }

  /// Get current user role
  Future<UserRole?> getCurrentRole() async {
    final user = await getCurrentUser();
    return user?.role;
  }

  /// Check if current user is a service provider
  Future<bool> isServiceProvider() async {
    final role = await getCurrentRole();
    return role?.isServiceProvider ?? false;
  }

  /// Check if current user is a user
  Future<bool> isUser() async {
    final role = await getCurrentRole();
    return role?.isUser ?? false;
  }

  /// Check if user has a specific role
  Future<bool> hasRole(UserRole role) async {
    final currentRole = await getCurrentRole();
    return currentRole == role;
  }
  /// Logout user - clears tokens and sets authenticated to false
  Future<void> logout() async {
    _isAuthenticated = false;
    _currentUser = null;
    await _tokenProvider.clear();
  }

  /// Clear authentication state without clearing tokens
  /// (Useful when you want to keep tokens but mark as logged out)
  void clearAuthenticationState() {
    _isAuthenticated = false;
    _currentUser = null;
  }
}
