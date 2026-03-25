import '../../domain/entities/prayer_schedule_entity.dart';

final class PrayerScheduleRequestModel extends PrayerScheduleRequestEntity {
  const PrayerScheduleRequestModel({
    required super.date,
    required super.latitude,
    required super.longitude,
  });

  factory PrayerScheduleRequestModel.fromEntity(
    PrayerScheduleRequestEntity entity,
  ) {
    return PrayerScheduleRequestModel(
      date: entity.date,
      latitude: entity.latitude,
      longitude: entity.longitude,
    );
  }

  Map<String, dynamic> get queryParameters => {
    'latitude': latitude,
    'longitude': longitude,
  };
}
