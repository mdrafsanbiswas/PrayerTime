import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/base/result.dart';
import '../../../../core/constants/prayer_schedule_defaults.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../domain/entities/prayer_schedule_entity.dart';

part 'prayer_times_provider.g.dart';

@riverpod
class PrayerTimes extends _$PrayerTimes {
  @override
  Future<PrayerScheduleEntity> build() async {
    return _fetchPrayerSchedule();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_fetchPrayerSchedule);
  }

  Future<PrayerScheduleEntity> _fetchPrayerSchedule() async {
    final result = await ref
        .read(fetchPrayerScheduleUseCaseProvider)
        .call(PrayerScheduleDefaults.request);

    return switch (result) {
      Success(:final data) => data,
      Error(:final error) => throw error,
    };
  }
}
