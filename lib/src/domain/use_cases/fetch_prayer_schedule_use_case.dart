import '../../core/base/result.dart';
import '../entities/prayer_schedule_entity.dart';
import '../repositories/prayer_schedule_repository.dart';

class FetchPrayerScheduleUseCase {
  FetchPrayerScheduleUseCase(this.repository);

  final PrayerScheduleRepository repository;

  Future<Result<PrayerScheduleEntity, String>> call(
    PrayerScheduleRequestEntity request,
  ) async {
    final result = await repository.fetchPrayerSchedule(request);

    return switch (result) {
      Success(:final data) => Success(data: data),
      Error(:final error) => Error(error.message),
    };
  }
}
