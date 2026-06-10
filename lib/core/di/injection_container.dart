import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/services/auth_service.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_user/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:ecommerce_user/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:ecommerce_user/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/app_bloc/app_bloc.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:ecommerce_user/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:ecommerce_user/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:ecommerce_user/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_user/features/favorites/data/datasources/favorite_remote_data_source.dart';
import 'package:ecommerce_user/features/favorites/data/repositories/favorite_repository_impl.dart';
import 'package:ecommerce_user/features/favorites/domain/repositories/favorite_repository.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_bloc.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_bloc.dart';
import 'package:ecommerce_user/features/orders/data/datasources/order_remote_data_source.dart';
import 'package:ecommerce_user/features/orders/data/repositories/order_repository_impl.dart';
import 'package:ecommerce_user/features/orders/domain/repositories/order_repository.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_bloc.dart';
import 'package:ecommerce_user/features/products/data/datasources/product_remote_data_source.dart';
import 'package:ecommerce_user/features/products/data/repositories/product_repository_impl.dart';
import 'package:ecommerce_user/features/products/domain/repositories/product_repository.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_bloc.dart';
import 'package:ecommerce_user/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:ecommerce_user/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:ecommerce_user/features/notifications/domain/repositories/notification_repository.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:ecommerce_user/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:ecommerce_user/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:ecommerce_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:ecommerce_user/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ecommerce_user/features/reviews/data/datasources/review_remote_data_source.dart';
import 'package:ecommerce_user/features/reviews/data/repositories/review_repository_impl.dart';
import 'package:ecommerce_user/features/reviews/domain/repositories/review_repository.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/payments/data/datasources/payment_remote_data_source.dart';
import 'package:ecommerce_user/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:ecommerce_user/features/payments/domain/repositories/payment_repository.dart';
import 'package:ecommerce_user/features/payments/presentation/bloc/payment_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:ecommerce_user/core/constants/api_constants.dart';
import 'package:ecommerce_user/core/networking/dio_client.dart';
import 'package:ecommerce_user/core/networking/interceptors/logging_interceptor.dart';
import 'package:ecommerce_user/core/networking/interceptors/auth_interceptor.dart';
import 'package:ecommerce_user/core/networking/interceptors/refresh_token_interceptor.dart';
import 'package:ecommerce_user/core/networking/interceptors/token_provider.dart';
import 'package:ecommerce_user/core/networking/interceptors/token_provider_impl.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info.dart';
import 'package:ecommerce_user/core/networking/network_info/network_info_impl.dart';
import 'package:ecommerce_user/core/storage/secure/secure_storage.dart';
import 'package:ecommerce_user/core/storage/secure/secure_storage_impl.dart';

final sl = GetIt.instance;

Future<void> setupDI() async {
  // -------------------- ERROR DISPLAY (global SnackBar) --------------------
  sl.registerSingleton<GlobalKey<ScaffoldMessengerState>>(
    GlobalKey<ScaffoldMessengerState>(),
  );
  sl.registerLazySingleton<ErrorDisplayService>(
    () => ErrorDisplayService(sl<GlobalKey<ScaffoldMessengerState>>()),
  );

  // -------------------- STORAGE --------------------
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  sl.registerLazySingleton<SecureStorage>(
    () => SecureStorageImpl(sl<FlutterSecureStorage>()),
  );

  // -------------------- NETWORKING --------------------
  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl<Connectivity>()),
  );

  sl.registerLazySingleton<TokenProvider>(
    () => TokenProviderImpl(sl<SecureStorage>()),
  );

  sl.registerLazySingleton<DioClient>(() {
    final tokenProvider = sl<TokenProvider>();
    final dio = Dio();

    return DioClient(
      interceptors: [
        AuthInterceptor(tokenProvider),
        RefreshTokenInterceptor(
          dio: dio,
          tokenProvider: tokenProvider,
          refreshEndpoint: ApiEndPoints.refreshToken,
        ),
        AppLoggingInterceptor(),
      ],
    );
  });

  // -------------------- AUTH FEATURE --------------------
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
      tokenProvider: sl<TokenProvider>(),
    ),
  );

  sl.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: sl<AuthRepository>(),
      authService: sl<AuthService>(),
      errorDisplayService: sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- AUTH SERVICE --------------------
  sl.registerLazySingleton<AuthService>(
    () => AuthService(
      tokenProvider: sl<TokenProvider>(),
      authRepository: sl<AuthRepository>(),
      profileRepository: sl<ProfileRepository>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // -------------------- APP BLOC --------------------
  sl.registerFactory<AppBloc>(() => AppBloc(authService: sl<AuthService>()));

  // -------------------- PRODUCTS FEATURE --------------------
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl<ProductRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<ProductBloc>(
    () => ProductBloc(sl<ProductRepository>(), sl<ErrorDisplayService>()),
  );

  // -------------------- PROVIDER PRODUCTS FEATURE (Manage Products) --------------------
  sl.registerFactory<ProviderProductBloc>(
    () => ProviderProductBloc(
      productRepository: sl<ProductRepository>(),
      errorDisplayService: sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- ORDERS FEATURE --------------------
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(
      remoteDataSource: sl<OrderRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<OrderBloc>(
    () => OrderBloc(sl<OrderRepository>(), sl<ErrorDisplayService>()),
  );

  // -------------------- PROVIDER ORDERS FEATURE (Manage Orders) --------------------

  sl.registerFactory<ProviderOrderBloc>(
    () => ProviderOrderBloc(
      orderRepository: sl<OrderRepository>(),
      errorDisplayService: sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- CART FEATURE --------------------
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      remoteDataSource: sl<CartRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<CartBloc>(
    () => CartBloc(sl<CartRepository>(), sl<ErrorDisplayService>()),
  );

  // -------------------- REVIEWS FEATURE --------------------
  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(
      remoteDataSource: sl<ReviewRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<ReviewBloc>(
    () => ReviewBloc(sl<ReviewRepository>(), sl<ErrorDisplayService>()),
  );

  //   // -------------------- FAVORITES FEATURE --------------------
  sl.registerLazySingleton<FavoriteRemoteDataSource>(
    () => FavoriteRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(
      remoteDataSource: sl<FavoriteRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<FavoriteBloc>(
    () => FavoriteBloc(sl<FavoriteRepository>(), sl<ErrorDisplayService>()),
  );

  // -------------------- PROFILE FEATURE --------------------
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<DioClient>()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: sl<ProfileRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<ProfileBloc>(
    () => ProfileBloc(
      profileRepository: sl<ProfileRepository>(),
      errorDisplayService: sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- NOTIFICATIONS FEATURE --------------------
  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(
      remoteDataSource: sl<NotificationRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<NotificationBloc>(
    () => NotificationBloc(
      sl<NotificationRepository>(),
      sl<ErrorDisplayService>(),
    ),
  );

  // -------------------- PAYMENTS FEATURE --------------------
  sl.registerLazySingleton<PaymentRemoteDataSource>(
    () => PaymentRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      remoteDataSource: sl<PaymentRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  sl.registerFactory<PaymentBloc>(
    () => PaymentBloc(sl<PaymentRepository>(), sl<ErrorDisplayService>()),
  );
}
