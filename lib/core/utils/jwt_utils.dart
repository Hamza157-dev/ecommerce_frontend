import 'dart:convert';

/// Utility class for JWT token operations
class JwtUtils {
  /// Decode JWT token and extract payload
  /// Returns null if token is invalid or cannot be decoded
  static Map<String, dynamic>? decodePayload(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        return null;
      }

      // Decode the payload (second part)
      final payload = parts[1];
      
      // Add padding if needed (base64url decoding)
      String normalizedPayload = payload;
      final padding = 4 - (payload.length % 4);
      if (padding != 4) {
        normalizedPayload += '=' * padding;
      }

      // Replace URL-safe characters
      normalizedPayload = normalizedPayload.replaceAll('-', '+').replaceAll('_', '/');

      // Decode base64
      final decodedBytes = base64Decode(normalizedPayload);
      final decodedString = utf8.decode(decodedBytes);
      
      return jsonDecode(decodedString) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// Extract user ID from JWT token
  /// Returns null if token is invalid or userId is not found
  static String? getUserIdFromToken(String token) {
    final payload = decodePayload(token);
    if (payload == null) {
      return null;
    }

    // JWT typically stores user ID as 'sub', '_id', or 'userId'
    return payload['sub'] as String? ?? 
           payload['_id'] as String? ?? 
           payload['userId'] as String?;
  }

  /// Check if token is expired
  /// Returns true if expired or if expiration cannot be determined
  static bool isTokenExpired(String token) {
    final payload = decodePayload(token);
    if (payload == null) {
      return true;
    }

    final exp = payload['exp'];
    if (exp == null) {
      return false; // No expiration claim, assume not expired
    }

    final expirationTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
    return DateTime.now().isAfter(expirationTime);
  }
}
