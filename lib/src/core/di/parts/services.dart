part of '../dependency_injection.dart';

Future<CacheService> cacheService(Ref ref) async {
  final preferences = await ref.watch(sharedPreferencesServiceProvider.future);
  return SharedPreferencesService(preferences);
}

RestClient restClientService(Ref ref) {
  return RestClient(ref.watch(dioServiceProvider));
}
