part of 'dependency_injection.dart';

final sharedPreferencesServiceProvider = FutureProvider<SharedPreferences>(
  sharedPreferencesService,
  name: 'sharedPreferencesServiceProvider',
);

final dioServiceProvider = Provider<Dio>(
  dioService,
  name: 'dioServiceProvider',
);

final cacheServiceProvider = FutureProvider<CacheService>(
  cacheService,
  name: 'cacheServiceProvider',
);

final restClientServiceProvider = Provider<RestClient>(
  restClientService,
  name: 'restClientServiceProvider',
);

final prayerScheduleRepositoryProvider = Provider<PrayerScheduleRepository>(
  prayerScheduleRepository,
  name: 'prayerScheduleRepositoryProvider',
);

final fetchPrayerScheduleUseCaseProvider = Provider<FetchPrayerScheduleUseCase>(
  fetchPrayerScheduleUseCase,
  name: 'fetchPrayerScheduleUseCaseProvider',
);
