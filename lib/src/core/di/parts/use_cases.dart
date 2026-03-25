part of '../dependency_injection.dart';

FetchPrayerScheduleUseCase fetchPrayerScheduleUseCase(Ref ref) {
  return FetchPrayerScheduleUseCase(
    ref.watch(prayerScheduleRepositoryProvider),
  );
}
