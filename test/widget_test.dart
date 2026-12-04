import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layout_practice/core/di/service_locator.dart';
import 'package:layout_practice/core/network/auth_interceptor.dart';
import 'package:layout_practice/data/repositories/ninjas_repository.dart';
import 'package:layout_practice/main.dart';

void main() {
  setUp(() {
    setupServiceLocator();
    getIt<Dio>().httpClientAdapter = _EmptyResponseAdapter();
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('quotes and facts use endpoints available on the free tier', () async {
    final adapter = _RecordingResponseAdapter();
    getIt<Dio>().httpClientAdapter = adapter;
    final repository = getIt<NinjasRepository>()..updateApiKey('test-api-key');

    final quotes = await repository.getQuotes(category: 'life');
    final facts = await repository.getFacts(limit: 3);

    expect(quotes.single.category, 'life');
    expect(facts, ['Fact 1', 'Fact 2', 'Fact 3']);
    expect(adapter.requests.first.uri.path, '/v2/randomquotes');
    expect(adapter.requests.first.queryParameters, {'categories': 'life'});
    expect(adapter.requests.skip(1).length, 3);
    expect(
      adapter.requests.skip(1).every(
            (request) =>
                request.uri.path.endsWith('/facts') &&
                !request.queryParameters.containsKey('limit'),
          ),
      isTrue,
    );
  });

  testWidgets('home shows three network sections', (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());
    await tester.pumpAndSettle();

    expect(find.text('Упражнения'), findsWidgets);
    expect(find.text('Цитаты'), findsOneWidget);
    expect(find.text('Факты'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('API key settings are available from the app bar',
      (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());
    await tester.tap(find.byTooltip('Настроить API-ключ'));
    await tester.pumpAndSettle();

    expect(find.text('API-ключ'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'test-api-key');
    expect(getIt<AuthInterceptor>().apiKey, 'test-api-key');
    expect(tester.takeException(), isNull);
  });

  testWidgets('home opens the notes assignment', (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());
    await tester.tap(find.byTooltip('Открыть заметки'));
    await tester.pumpAndSettle();

    expect(find.text('Заметки'), findsOneWidget);
    expect(find.text('Введите текст заметки...'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _EmptyResponseAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      '[]',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _RecordingResponseAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final isQuoteRequest = options.uri.path.endsWith('/v2/randomquotes');
    final factRequestCount =
        requests.where((request) => request.uri.path.endsWith('/facts')).length;
    final body = isQuoteRequest
        ? '[{"quote":"A quote","author":"An author","categories":["life"]}]'
        : '[{"fact":"Fact $factRequestCount"}]';
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
