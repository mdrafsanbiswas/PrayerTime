import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prayer_time/main.dart';

void main() {
  testWidgets('renders prayer schedule data', (WidgetTester tester) async {
    await tester.pumpWidget(
      MyApp(repository: _FakePrayerScheduleRepository()),
    );

    await tester.pump();

    expect(find.text('Prayer Time'), findsOneWidget);
    expect(find.text('Daily Prayer Times'), findsOneWidget);
    expect(find.text('Dhaka'), findsOneWidget);
    expect(find.text('Fajr'), findsOneWidget);
    expect(find.text('04:42'), findsOneWidget);
    expect(find.text('Isha'), findsOneWidget);
    expect(find.text('19:27'), findsOneWidget);
  });
}

class _FakePrayerScheduleRepository extends PrayerScheduleRepository {
  @override
  Future<PrayerSchedule> fetchSchedule() async {
    return PrayerSchedule(
      readableDate: '25 Mar 2026',
      hijriSummary: '06-10-1447 Shawwal 1447',
      timezone: 'Asia/Dhaka',
      methodName: 'University of Islamic Sciences, Karachi',
      latitude: 23.820981,
      longitude: 90.373523,
      mainPrayers: const [
        PrayerTimeEntry(
          label: 'Fajr',
          time: '04:42',
          icon: Icons.nightlight_round,
          tint: Color(0xFF3F6AB6),
        ),
        PrayerTimeEntry(
          label: 'Dhuhr',
          time: '12:05',
          icon: Icons.wb_sunny_rounded,
          tint: Color(0xFFC87D1E),
        ),
        PrayerTimeEntry(
          label: 'Asr',
          time: '15:31',
          icon: Icons.sunny_snowing,
          tint: Color(0xFF8D6E63),
        ),
        PrayerTimeEntry(
          label: 'Maghrib',
          time: '18:12',
          icon: Icons.wb_twilight,
          tint: Color(0xFFC05A4A),
        ),
        PrayerTimeEntry(
          label: 'Isha',
          time: '19:27',
          icon: Icons.dark_mode_rounded,
          tint: Color(0xFF2F5967),
        ),
      ],
      supportingTimes: const [],
    );
  }
}
