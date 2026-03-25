import '../../core/base/failure.dart';
import '../../core/base/repository.dart';
import '../../core/base/result.dart';
import '../entities/prayer_schedule_entity.dart';

abstract base class PrayerScheduleRepository extends Repository {
  Future<Result<PrayerScheduleEntity, Failure>> fetchPrayerSchedule(
    PrayerScheduleRequestEntity request,
  );
}
