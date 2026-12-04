import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({String apiKey = ''}) : _apiKey = apiKey;

  String _apiKey;

  String get apiKey => _apiKey;

  void updateApiKey(String apiKey) {
    _apiKey = apiKey.trim();
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    if (_apiKey.isNotEmpty) {
      options.headers['X-Api-Key'] = _apiKey;
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final responseData = err.response?.data;
    final apiMessage = switch (responseData) {
      String value when value.trim().isNotEmpty => value.trim(),
      Map value when value['error'] is String => value['error'] as String,
      Map value when value['message'] is String => value['message'] as String,
      _ => null,
    };
    handler.next(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: err.error,
        message: apiMessage ?? err.message ?? 'Ошибка сетевого запроса',
      ),
    );
  }
}
