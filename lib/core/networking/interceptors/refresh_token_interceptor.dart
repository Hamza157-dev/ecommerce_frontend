import 'package:dio/dio.dart';
import 'package:ecommerce_user/core/networking/interceptors/token_provider.dart';

class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final TokenProvider tokenProvider;
  final String refreshEndpoint;

  bool _isRefreshing = false;
  final List<Function()> _queue = [];

  RefreshTokenInterceptor({
    required this.dio,
    required this.tokenProvider,
    required this.refreshEndpoint,
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final refreshToken = await tokenProvider.getRefreshToken();
    if (refreshToken == null) {
      return handler.reject(err);
    }

    if (_isRefreshing) {
      _queue.add(() async {
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
      });
      return;
    }

    _isRefreshing = true;

    try {
      final response = await dio.post(
        refreshEndpoint,
        data: {'refreshToken': refreshToken},
      );

      final newAccessToken = response.data['accessToken'];
      final newRefreshToken = response.data['refreshToken'];

      await tokenProvider.saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );

      _isRefreshing = false;

      for (final retry in _queue) {
        await retry();
      }
      _queue.clear();

      final retryResponse = await dio.fetch(err.requestOptions);
      handler.resolve(retryResponse);
    } catch (_) {
      _isRefreshing = false;
      _queue.clear();
      await tokenProvider.clear();
      handler.reject(err);
    }
  }
}
