import 'package:dio/dio.dart';

import '../../core/network/auth_interceptor.dart';
import '../../core/network/api_constants.dart';
import '../models/exercise.dart';
import '../models/quote.dart';

class NinjasRepository {
  NinjasRepository(this._dio, this._authInterceptor);

  final Dio _dio;
  final AuthInterceptor _authInterceptor;

  String get apiKey => _authInterceptor.apiKey;

  void updateApiKey(String apiKey) {
    _authInterceptor.updateApiKey(apiKey);
  }

  void _ensureApiKey() {
    if (_authInterceptor.apiKey.trim().isEmpty ||
        _authInterceptor.apiKey == ApiConstants.testApiKey) {
      throw StateError(
        'Вставьте действующий API-ключ через значок ключа в верхней панели.',
      );
    }
  }

  Future<List<Exercise>> getExercises({
    String? muscle,
    String? difficulty,
  }) async {
    _ensureApiKey();
    final response = await _dio.get<List<dynamic>>(
      '/exercises',
      queryParameters: {
        if (muscle != null) 'muscle': muscle,
        if (difficulty != null) 'difficulty': difficulty,
      },
    );
    return _parseList(response.data, Exercise.fromJson);
  }

  Future<List<Quote>> getQuotes({required String category}) async {
    _ensureApiKey();
    final response = await _dio.get<List<dynamic>>(
      'https://api.api-ninjas.com/v2/randomquotes',
      queryParameters: {'categories': category},
    );
    return _parseList(response.data, Quote.fromJson);
  }

  Future<List<String>> getFacts({required int limit}) async {
    _ensureApiKey();
    if (limit < 1 || limit > 10) {
      throw RangeError.range(limit, 1, 10, 'limit');
    }

    final facts = <String>[];
    for (var index = 0; index < limit; index++) {
      final response = await _dio.get<List<dynamic>>('/facts');
      final batch = _parseList(
        response.data,
        (json) => json['fact'] as String? ?? '',
      );
      if (batch.isEmpty) break;
      facts.addAll(batch);
    }
    return facts;
  }

  List<T> _parseList<T>(
    List<dynamic>? data,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (data == null) {
      throw const FormatException('Сервер вернул пустой ответ.');
    }
    return data.map((item) {
      if (item is! Map) {
        throw const FormatException('Не удалось прочитать ответ сервера.');
      }
      return fromJson(Map<String, dynamic>.from(item));
    }).toList();
  }
}
