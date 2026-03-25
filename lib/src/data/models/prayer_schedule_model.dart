import 'package:flutter/material.dart';

import '../../domain/entities/prayer_schedule_entity.dart';

final class PrayerScheduleModel extends PrayerScheduleEntity {
  const PrayerScheduleModel({
    required super.readableDate,
    required super.hijriSummary,
    required super.timezone,
    required super.methodName,
    required super.latitude,
    required super.longitude,
    required super.mainPrayers,
    required super.supportingTimes,
  });

  factory PrayerScheduleModel.fromJson(Map<String, dynamic> json) {
    final data = Map<String, dynamic>.from(json['data'] as Map);
    final timings = Map<String, dynamic>.from(data['timings'] as Map);
    final date = Map<String, dynamic>.from(data['date'] as Map);
    final hijri = Map<String, dynamic>.from(date['hijri'] as Map);
    final hijriMonth = Map<String, dynamic>.from(hijri['month'] as Map);
    final meta = Map<String, dynamic>.from(data['meta'] as Map);
    final method = Map<String, dynamic>.from(meta['method'] as Map);

    return PrayerScheduleModel(
      readableDate: (date['readable'] ?? '').toString(),
      hijriSummary:
          '${(hijri['date'] ?? '').toString()} '
          '${(hijriMonth['en'] ?? '').toString()} '
          '${(hijri['year'] ?? '').toString()}',
      timezone: (meta['timezone'] ?? '').toString(),
      methodName: (method['name'] ?? '').toString(),
      latitude: _toDouble(meta['latitude']),
      longitude: _toDouble(meta['longitude']),
      mainPrayers: [
        PrayerTimeEntryEntity(
          label: 'Fajr',
          time: _timeOf(timings, 'Fajr'),
          icon: Icons.nightlight_round,
          tint: const Color(0xFF3F6AB6),
        ),
        PrayerTimeEntryEntity(
          label: 'Dhuhr',
          time: _timeOf(timings, 'Dhuhr'),
          icon: Icons.wb_sunny_rounded,
          tint: const Color(0xFFC87D1E),
        ),
        PrayerTimeEntryEntity(
          label: 'Asr',
          time: _timeOf(timings, 'Asr'),
          icon: Icons.sunny_snowing,
          tint: const Color(0xFF8D6E63),
        ),
        PrayerTimeEntryEntity(
          label: 'Maghrib',
          time: _timeOf(timings, 'Maghrib'),
          icon: Icons.wb_twilight,
          tint: const Color(0xFFC05A4A),
        ),
        PrayerTimeEntryEntity(
          label: 'Isha',
          time: _timeOf(timings, 'Isha'),
          icon: Icons.dark_mode_rounded,
          tint: const Color(0xFF2F5967),
        ),
      ],
      supportingTimes: [
        PrayerTimeEntryEntity(
          label: 'Imsak',
          time: _timeOf(timings, 'Imsak'),
          icon: Icons.alarm_rounded,
          tint: const Color(0xFF7E57C2),
        ),
        PrayerTimeEntryEntity(
          label: 'Sunrise',
          time: _timeOf(timings, 'Sunrise'),
          icon: Icons.wb_sunny_outlined,
          tint: const Color(0xFFE09F3E),
        ),
        PrayerTimeEntryEntity(
          label: 'Sunset',
          time: _timeOf(timings, 'Sunset'),
          icon: Icons.brightness_5_rounded,
          tint: const Color(0xFFDD6E42),
        ),
        PrayerTimeEntryEntity(
          label: 'Midnight',
          time: _timeOf(timings, 'Midnight'),
          icon: Icons.bedtime_rounded,
          tint: const Color(0xFF4A6073),
        ),
        PrayerTimeEntryEntity(
          label: 'First Third',
          time: _timeOf(timings, 'Firstthird'),
          icon: Icons.looks_one_rounded,
          tint: const Color(0xFF338A72),
        ),
        PrayerTimeEntryEntity(
          label: 'Last Third',
          time: _timeOf(timings, 'Lastthird'),
          icon: Icons.looks_3_rounded,
          tint: const Color(0xFF2A9D8F),
        ),
      ],
    );
  }

  static double _toDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value.toString()) ?? 0;
  }

  static String _timeOf(Map<String, dynamic> json, String key) {
    return (json[key] ?? '').toString().split(' ').first;
  }
}
