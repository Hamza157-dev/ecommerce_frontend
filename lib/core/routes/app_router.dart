import 'package:ecommerce_user/core/services/auth_service.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_user/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce_user/features/cart/presentation/pages/checkout_page.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:ecommerce_user/features/favorites/presentation/pages/favorites_page.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/pages/manage_order_page.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_bloc.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_bloc.dart';
import 'package:ecommerce_user/features/manage_products/presentation/pages/manage_product_page.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:ecommerce_user/features/notifications/presentation/pages/notification_page.dart';
import 'package:ecommerce_user/features/payments/presentation/bloc/payment_bloc.dart';
import 'package:ecommerce_user/features/payments/presentation/pages/payment_page.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_bloc.dart';
import 'package:ecommerce_user/features/orders/presentation/pages/order_details_page.dart';
import 'package:ecommerce_user/features/orders/presentation/pages/orders_page.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_bloc.dart';
import 'package:ecommerce_user/features/products/presentation/pages/product_details_page.dart';
import 'package:ecommerce_user/features/products/presentation/pages/products_page.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ecommerce_user/features/profile/presentation/pages/profile_page.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/reviews/presentation/pages/reviews_page.dart';
import 'package:ecommerce_user/features/reviews/presentation/pages/create_review_page.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/splash_page.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/login_page.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/register_page.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/verify_email_page.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:ecommerce_user/features/auth/presentation/pages/reset_password_page.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:ecommerce_user/core/di/injection_container.dart' as di;

class AppRouter {
  /// Route guard for service-provider-only pages
  /// Redirects to login if user is not authenticated or not a service provider
  static Future<String?> _serviceProviderGuard(GoRouterState state) async {
    final authService = di.sl<AuthService>();

    // Check if user is authenticated
    if (!authService.isAuthenticated) {
      return RoutesNames.login;
    }

    // Check if user is a service provider
    final isServiceProvider = await authService.isServiceProvider();
    if (!isServiceProvider) {
      // Redirect to login with error message
      return '${RoutesNames.login}?error=unauthorized';
    }

    return null; // Allow access
  }

  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: RoutesNames.splash,
    routes: [
      GoRoute(
        path: RoutesNames.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RoutesNames.login,
        name: 'login',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.register,
        name: 'register',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const RegisterPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.verifyEmail,
        name: 'verify-email',
        builder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          return BlocProvider(
            create: (context) => di.sl<AuthBloc>(),
            child: VerifyEmailPage(email: email),
          );
        },
      ),
      GoRoute(
        path: RoutesNames.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<AuthBloc>(),
          child: const ForgotPasswordPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.resetPassword,
        name: 'reset-password',
        builder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          final code = state.uri.queryParameters['code'] ?? '';
          return BlocProvider(
            create: (context) => di.sl<AuthBloc>(),
            child: ResetPasswordPage(email: email, code: code),
          );
        },
      ),
      // Placeholder for home/products routes
      GoRoute(
        path: RoutesNames.products,
        name: 'products',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ProductBloc>(),
          child: const ProductsPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.productDetails,
        name: 'product-details',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => di.sl<CartBloc>()),
            BlocProvider(create: (context) => di.sl<FavoriteBloc>()),
            BlocProvider(create: (context) => di.sl<ReviewBloc>()),
          ],
          child: ProductDetailsPage(product: state.extra as ProductEntity),
        ),
      ),
      GoRoute(
        path: RoutesNames.orders,
        name: 'orders',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => di.sl<OrderBloc>()),
            BlocProvider(create: (context) => di.sl<CartBloc>()),
          ],
          child: const OrdersPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.orderDetails,
        name: 'order-details',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ReviewBloc>(),
          child: OrderDetailsPage(order: state.extra as OrderEntity),
        ),
      ),
      GoRoute(
        path: RoutesNames.cart,
        name: 'cart',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<CartBloc>(),
          child: const CartPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.checkout,
        name: 'checkout',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<CartBloc>(),
          child: const CheckoutPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.reviews,
        name: 'reviews',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ReviewBloc>(),
          child: const ReviewsPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.createReview,
        name: 'create-review',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ReviewBloc>(),
          child: CreateReviewPage(order: state.extra as OrderEntity),
        ),
      ),
      GoRoute(
        path: RoutesNames.favorites,
        name: 'favorites',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<FavoriteBloc>(),
          child: const FavoritesPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.profile,
        name: 'profile',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ProfileBloc>(),
          child: const ProfilePage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.notifications,
        name: 'notifications',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<NotificationBloc>(),
          child: const NotificationPage(),
        ),
      ),
      GoRoute(
        path: RoutesNames.payment,
        name: 'payment',
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<PaymentBloc>(),
          child: PaymentPage(order: state.extra as OrderEntity),
        ),
      ),

      GoRoute(
        name: 'manage_orders',
        path: RoutesNames.manageOrders,
        redirect: (context, state) => _serviceProviderGuard(state),
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ProviderOrderBloc>(),
          child: const ManageOrderPage(),
        ),
      ),
      GoRoute(
        name: 'manage_products',
        path: RoutesNames.manageProducts,
        redirect: (context, state) => _serviceProviderGuard(state),
        builder: (context, state) => BlocProvider(
          create: (context) => di.sl<ProviderProductBloc>(),
          child: const ManageProductPage(),
        ),
      ),
    ],
  );
}
