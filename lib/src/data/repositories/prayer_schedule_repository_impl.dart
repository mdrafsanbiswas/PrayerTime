import '../../core/base/failure.dart';
import '../../core/base/result.dart';
import '../../domain/entities/prayer_schedule_entity.dart';
import '../../domain/repositories/prayer_schedule_repository.dart';
import '../models/prayer_schedule_model.dart';
import '../models/prayer_schedule_request_model.dart';
import '../services/network/rest_client.dart';

final class PrayerScheduleRepositoryImpl extends PrayerScheduleRepository {
  PrayerScheduleRepositoryImpl({required this.remote});

  final RestClient remote;

  @override
  Future<Result<PrayerScheduleEntity, Failure>> fetchPrayerSchedule(
    PrayerScheduleRequestEntity request,
  ) async {
    return asyncGuard(() async {
      final model = PrayerScheduleRequestModel.fromEntity(request);
      final response = await remote.getPrayerTimes(
        model.date,
        model.queryParameters,
      );

      return PrayerScheduleModel.fromJson(
        Map<String, dynamic>.from(response.data as Map),
      );
    });
  }
}
