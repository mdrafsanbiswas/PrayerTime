import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, PrayerScheduleRepository? repository})
    : repository = repository ?? const PrayerScheduleRepository();

  final PrayerScheduleRepository repository;

  @override
  Widget build(BuildContext context) {
    const sand = Color(0xFFF7F1E5);
    const deepTeal = Color(0xFF184E4A);
    const moss = Color(0xFF2F7A68);

    return MaterialApp(
      title: 'Prayer Time',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: moss,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: sand,
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: deepTeal,
          displayColor: deepTeal,
        ),
        useMaterial3: true,
      ),
      home: PrayerTimesPage(repository: repository),
    );
  }
}

class PrayerTimesPage extends StatefulWidget {
  const PrayerTimesPage({super.key, required this.repository});

  final PrayerScheduleRepository repository;

  @override
  State<PrayerTimesPage> createState() => _PrayerTimesPageState();
}

class _PrayerTimesPageState extends State<PrayerTimesPage> {
  late Future<PrayerSchedule> _scheduleFuture;

  @override
  void initState() {
    super.initState();
    _scheduleFuture = widget.repository.fetchSchedule();
  }

  Future<void> _refresh() async {
    setState(() {
      _scheduleFuture = widget.repository.fetchSchedule();
    });
    await _scheduleFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8F4F0), Color(0xFFF7F1E5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FutureBuilder<PrayerSchedule>(
            future: _scheduleFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const _LoadingState();
              }

              if (snapshot.hasError) {
                return _ErrorState(
                  onRetry: _refresh,
                  message: snapshot.error.toString(),
                );
              }

              final schedule = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _refresh,
                color: const Color(0xFF2F7A68),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = _cardWidthFor(constraints.maxWidth);

                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(20),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1120),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _HeaderCard(
                                  schedule: schedule,
                                  onRefreshPressed: _refresh,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  'Daily Prayer Times',
                                  style: Theme.of(context).textTheme.headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: const Color(0xFF163D38),
                                      ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Prayer timings from the Aladhan API for ${schedule.locationLabel}.',
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color: const Color(0xFF52736D),
                                      ),
                                ),
                                const SizedBox(height: 20),
                                Wrap(
                                  spacing: 16,
                                  runSpacing: 16,
                                  children: [
                                    for (final prayer in schedule.mainPrayers)
                                      SizedBox(
                                        width: cardWidth,
                                        child: PrayerTimeCard(entry: prayer),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 28),
                                Text(
                                  'More Timings',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF163D38),
                                      ),
                                ),
                                const SizedBox(height: 16),
                                Wrap(
                                  spacing: 16,
                                  runSpacing: 16,
                                  children: [
                                    for (final prayer in schedule.supportingTimes)
                                      SizedBox(
                                        width: cardWidth,
                                        child: PrayerTimeCard(
                                          entry: prayer,
                                          compact: true,
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 28),
                                _InfoStrip(schedule: schedule),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  double _cardWidthFor(double maxWidth) {
    if (maxWidth >= 1080) {
      return 202;
    }
    if (maxWidth >= 720) {
      return (maxWidth - 56) / 2;
    }
    return maxWidth - 40;
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.schedule, required this.onRefreshPressed});

  final PrayerSchedule schedule;
  final Future<void> Function() onRefreshPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF184E4A), Color(0xFF2F7A68)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22184E4A),
            blurRadius: 24,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prayer Time',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      schedule.locationLabel,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFFE3F5EF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${schedule.readableDate}  •  ${schedule.hijriSummary}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: const Color(0xFFD4ECE5),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: () => onRefreshPressed(),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFEEF7F3),
                  foregroundColor: const Color(0xFF184E4A),
                ),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _FactChip(
                icon: Icons.public_rounded,
                label: schedule.timezone,
              ),
              _FactChip(
                icon: Icons.auto_awesome,
                label: schedule.methodName,
              ),
              _FactChip(
                icon: Icons.pin_drop_outlined,
                label:
                    '${schedule.latitude.toStringAsFixed(4)}, ${schedule.longitude.toStringAsFixed(4)}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactChip extends StatelessWidget {
  const _FactChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0x26FFFFFF),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class PrayerTimeCard extends StatelessWidget {
  const PrayerTimeCard({super.key, required this.entry, this.compact = false});

  final PrayerTimeEntry entry;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 18 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE1E9E4)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140E2F2B),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: compact ? 42 : 48,
            height: compact ? 42 : 48,
            decoration: BoxDecoration(
              color: entry.tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(entry.icon, color: entry.tint),
          ),
          SizedBox(height: compact ? 14 : 18),
          Text(
            entry.label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: const Color(0xFF244440),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            entry.time,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF163D38),
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoStrip extends StatelessWidget {
  const _InfoStrip({required this.schedule});

  final PrayerSchedule schedule;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF7),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7DED0)),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 12,
        children: [
          _InfoItem(label: 'Gregorian', value: schedule.readableDate),
          _InfoItem(label: 'Hijri', value: schedule.hijriSummary),
          _InfoItem(label: 'Timezone', value: schedule.timezone),
          _InfoItem(label: 'Method', value: schedule.methodName),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: const Color(0xFF7A8D88),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: const Color(0xFF163D38),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: Color(0xFF2F7A68)),
          SizedBox(height: 16),
          Text('Loading prayer times...'),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry, required this.message});

  final Future<void> Function() onRetry;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: Color(0xFF2F7A68),
            ),
            const SizedBox(height: 14),
            Text(
              'Unable to load prayer times',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF5F726D),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => onRetry(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}

class PrayerScheduleRepository {
  const PrayerScheduleRepository({http.Client? client}) : _client = client;

  static final Uri _endpoint = Uri.parse(
    'https://api.aladhan.com/v1/timings/25-03-2026?latitude=23.820981&longitude=90.373523',
  );

  final http.Client? _client;

  Future<PrayerSchedule> fetchSchedule() async {
    final client = _client ?? http.Client();

    try {
      final response = await client.get(_endpoint);

      if (response.statusCode != 200) {
        throw Exception('Request failed with status ${response.statusCode}.');
      }

      final payload = jsonDecode(response.body) as Map<String, dynamic>;
      final code = payload['code'];

      if (code != 200) {
        throw Exception('API returned code $code.');
      }

      return PrayerSchedule.fromJson(payload);
    } finally {
      if (_client == null) {
        client.close();
      }
    }
  }
}

class PrayerSchedule {
  PrayerSchedule({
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
  final List<PrayerTimeEntry> mainPrayers;
  final List<PrayerTimeEntry> supportingTimes;

  String get locationLabel => timezone.split('/').last.replaceAll('_', ' ');

  factory PrayerSchedule.fromJson(Map<String, dynamic> json) {
    final data = Map<String, dynamic>.from(json['data'] as Map);
    final timings = Map<String, dynamic>.from(data['timings'] as Map);
    final date = Map<String, dynamic>.from(data['date'] as Map);
    final hijri = Map<String, dynamic>.from(date['hijri'] as Map);
    final hijriMonth = Map<String, dynamic>.from(hijri['month'] as Map);
    final meta = Map<String, dynamic>.from(data['meta'] as Map);
    final method = Map<String, dynamic>.from(meta['method'] as Map);

    return PrayerSchedule(
      readableDate: _readString(date, 'readable'),
      hijriSummary:
          '${_readString(hijri, 'date')} ${_readString(hijriMonth, 'en')} ${_readString(hijri, 'year')}',
      timezone: _readString(meta, 'timezone'),
      methodName: _readString(method, 'name'),
      latitude: _readDouble(meta, 'latitude'),
      longitude: _readDouble(meta, 'longitude'),
      mainPrayers: [
        PrayerTimeEntry(
          label: 'Fajr',
          time: _readTime(timings, 'Fajr'),
          icon: Icons.nightlight_round,
          tint: const Color(0xFF3F6AB6),
        ),
        PrayerTimeEntry(
          label: 'Dhuhr',
          time: _readTime(timings, 'Dhuhr'),
          icon: Icons.wb_sunny_rounded,
          tint: const Color(0xFFC87D1E),
        ),
        PrayerTimeEntry(
          label: 'Asr',
          time: _readTime(timings, 'Asr'),
          icon: Icons.sunny_snowing,
          tint: const Color(0xFF8D6E63),
        ),
        PrayerTimeEntry(
          label: 'Maghrib',
          time: _readTime(timings, 'Maghrib'),
          icon: Icons.wb_twilight,
          tint: const Color(0xFFC05A4A),
        ),
        PrayerTimeEntry(
          label: 'Isha',
          time: _readTime(timings, 'Isha'),
          icon: Icons.dark_mode_rounded,
          tint: const Color(0xFF2F5967),
        ),
      ],
      supportingTimes: [
        PrayerTimeEntry(
          label: 'Imsak',
          time: _readTime(timings, 'Imsak'),
          icon: Icons.alarm_rounded,
          tint: const Color(0xFF7E57C2),
        ),
        PrayerTimeEntry(
          label: 'Sunrise',
          time: _readTime(timings, 'Sunrise'),
          icon: Icons.wb_sunny_outlined,
          tint: const Color(0xFFE09F3E),
        ),
        PrayerTimeEntry(
          label: 'Sunset',
          time: _readTime(timings, 'Sunset'),
          icon: Icons.brightness_5_rounded,
          tint: const Color(0xFFDD6E42),
        ),
        PrayerTimeEntry(
          label: 'Midnight',
          time: _readTime(timings, 'Midnight'),
          icon: Icons.bedtime_rounded,
          tint: const Color(0xFF4A6073),
        ),
        PrayerTimeEntry(
          label: 'First Third',
          time: _readTime(timings, 'Firstthird'),
          icon: Icons.looks_one_rounded,
          tint: const Color(0xFF338A72),
        ),
        PrayerTimeEntry(
          label: 'Last Third',
          time: _readTime(timings, 'Lastthird'),
          icon: Icons.looks_3_rounded,
          tint: const Color(0xFF2A9D8F),
        ),
      ],
    );
  }

  static String _readString(Map<String, dynamic> json, String key) {
    return (json[key] ?? '').toString();
  }

  static double _readDouble(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value.toString()) ?? 0;
  }

  static String _readTime(Map<String, dynamic> json, String key) {
    final raw = _readString(json, key);
    return raw.split(' ').first;
  }
}

class PrayerTimeEntry {
  const PrayerTimeEntry({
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
