import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_time/src/app.dart';
import 'package:prayer_time/src/core/base/failure.dart';
import 'package:prayer_time/src/core/base/result.dart';
import 'package:prayer_time/src/core/di/dependency_injection.dart';
import 'package:prayer_time/src/domain/entities/prayer_schedule_entity.dart';
import 'package:prayer_time/src/domain/repositories/prayer_schedule_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('renders prayer schedule data', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prayerScheduleRepositoryProvider.overrideWithValue(
            _FakePrayerScheduleRepository(),
          ),
        ],
        child: const MyApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Prayer Time'), findsOneWidget);
    expect(find.text('Daily Prayer Times'), findsOneWidget);
    expect(find.text('Fajr'), findsOneWidget);
    expect(find.text('04:42'), findsOneWidget);
    expect(find.text('Isha'), findsOneWidget);
    expect(find.text('19:27'), findsOneWidget);
  });
}

final class _FakePrayerScheduleRepository extends PrayerScheduleRepository {
  @override
  Future<Result<PrayerScheduleEntity, Failure>> fetchPrayerSchedule(
    PrayerScheduleRequestEntity request,
  ) async {
    return const Success(
      data: PrayerScheduleEntity(
        readableDate: '25 Mar 2026',
        hijriSummary: '06-10-1447 Shawwal 1447',
        timezone: 'Asia/Dhaka',
        methodName: 'University of Islamic Sciences, Karachi',
        latitude: 23.820981,
        longitude: 90.373523,
        mainPrayers: [
          PrayerTimeEntryEntity(
            label: 'Fajr',
            time: '04:42',
            icon: Icons.nightlight_round,
            tint: Color(0xFF3F6AB6),
          ),
          PrayerTimeEntryEntity(
            label: 'Dhuhr',
            time: '12:05',
            icon: Icons.wb_sunny_rounded,
            tint: Color(0xFFC87D1E),
          ),
          PrayerTimeEntryEntity(
            label: 'Asr',
            time: '15:31',
            icon: Icons.sunny_snowing,
            tint: Color(0xFF8D6E63),
          ),
          PrayerTimeEntryEntity(
            label: 'Maghrib',
            time: '18:12',
            icon: Icons.wb_twilight,
            tint: Color(0xFFC05A4A),
          ),
          PrayerTimeEntryEntity(
            label: 'Isha',
            time: '19:27',
            icon: Icons.dark_mode_rounded,
            tint: Color(0xFF2F5967),
          ),
        ],
        supportingTimes: [
          PrayerTimeEntryEntity(
            label: 'Sunrise',
            time: '05:58',
            icon: Icons.wb_sunny_outlined,
            tint: Color(0xFFE09F3E),
          ),
        ],
      ),
    );
  }
}
