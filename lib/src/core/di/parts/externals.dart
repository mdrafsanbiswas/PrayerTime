part of '../dependency_injection.dart';

Future<SharedPreferences> sharedPreferencesService(Ref ref) async {
  return SharedPreferences.getInstance();
}

Dio dioService(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Endpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: const {'Accept': 'application/json'},
    ),
  );

  dio.interceptors.add(
    PrettyDioLogger(requestBody: false, responseBody: false),
  );

  return dio;
}
