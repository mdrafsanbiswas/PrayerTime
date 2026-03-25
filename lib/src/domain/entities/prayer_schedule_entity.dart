import 'package:flutter/material.dart';

class PrayerScheduleRequestEntity {
  const PrayerScheduleRequestEntity({
    required this.date,
    required this.latitude,
    required this.longitude,
  });

  final String date;
  final double latitude;
  final double longitude;
}

class PrayerTimeEntryEntity {
  const PrayerTimeEntryEntity({
    required this.label,
    required this.time,
    required this.icon,
    required this.tint,
  });

  final String label;
  final String time;
  final IconData icon;
  final Color tint;
}

class PrayerScheduleEntity {
  const PrayerScheduleEntity({
    required this.readableDate,
    required this.hijriSummary,
    required this.timezone,
    required this.methodName,
    required this.latitude,
    required this.longitude,
    required this.mainPrayers,
    required this.supportingTimes,
  });

  final String readableDate;
  final String hijriSummary;
  final String timezone;
  final String methodName;
  final double latitude;
  final double longitude;
  final List<PrayerTimeEntryEntity> mainPrayers;
  final List<PrayerTimeEntryEntity> supportingTimes;

  String get locationLabel => timezone.split('/').last.replaceAll('_', ' ');
}
