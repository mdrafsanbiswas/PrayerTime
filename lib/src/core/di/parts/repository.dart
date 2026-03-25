part of '../dependency_injection.dart';

PrayerScheduleRepository prayerScheduleRepository(Ref ref) {
  return PrayerScheduleRepositoryImpl(
    remote: ref.watch(restClientServiceProvider),
  );
}
