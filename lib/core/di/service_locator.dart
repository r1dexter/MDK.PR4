import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../network/api_constants.dart';
import '../network/auth_interceptor.dart';
import '../../data/repositories/ninjas_repository.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  if (getIt.isRegistered<NinjasRepository>()) return;

  getIt.registerSingleton<AuthInterceptor>(AuthInterceptor());
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: const {'Accept': 'application/json'},
      ),
    );
    dio.interceptors.addAll([
      getIt<AuthInterceptor>(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
      ),
    ]);
    return dio;
  });
  getIt.registerLazySingleton<NinjasRepository>(
    () => NinjasRepository(getIt<Dio>(), getIt<AuthInterceptor>()),
  );
}
