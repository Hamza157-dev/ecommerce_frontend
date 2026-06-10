//API-related constants (base URLs, endpoints, headers keys).
// Endpoints aligned with API.md (base path: /api).

class ApiConstants {
  // static const String baseUrl = 'http://192.168.1.6:3000/api';
  static const String baseUrl = 'http://localhost:3000/api';
}

class ApiEndPoints {
  // Auth — /api/auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String logout = '/auth/logout';
  static const String logoutAll = '/auth/logout-all';
  static const String refreshToken = '/auth/refresh-token';

  // User — /api/user
  static const String userMe = '/user/me';
  static const String registerFcmToken = '/user/me/fcm-token';

  // Products — /api/products
  static const String products = '/products';
  static const String productsMeList = '/products/me/list';
  static String productById(String id) => '/products/$id';
  static String updateProduct(String id) => '/products/$id';
  static String deleteProduct(String id) => '/products/$id';
  static const String createProduct = '/products';

  // Cart — /api/cart
  static const String cart = '/cart';
  static const String addToCart = '/cart/items';
  static String updateCartItem(String productId) => '/cart/items/$productId';
  static String removeFromCart(String productId) => '/cart/items/$productId';
  static const String checkout = '/cart/checkout';

  // Orders — /api/order
  static const String myOrders = '/order/me';
  static String orderById(String id) => '/order/$id';
  static String cancelOrder(String orderId) => '/order/me/$orderId/cancel';
  static String updateOrder(String id) => '/order/$id';
  static String orderInvoice(String id) => '/order/$id/invoice';
  static const String providerOrders = '/order/provider/orders';

  // Payment — /api/payment
  static const String createPaymentIntent = '/payment/intents';
  static String refundPayment(String id) => '/payment/$id/refund';
  static const String paymentWebhook = '/payments/webhook';

  // Favorites — /api/favorite
  static const String favoritesMe = '/favorite/me';
  static String favoriteCheck(String productId) => '/favorite/me/check/$productId';
  static const String addFavorite = '/favorite';
  static String removeFavorite(String productId) => '/favorite/$productId';

  // Reviews — /api/review
  static String productReviews(String productId) => '/review/products/$productId';
  static const String myReviews = '/review/me';
  static const String createReview = '/review';
  static String updateReview(String id) => '/review/$id';
  static String deleteReview(String id) => '/review/$id';

  // Notifications — /api/notification
  static const String myNotifications = '/notification/me';

}
