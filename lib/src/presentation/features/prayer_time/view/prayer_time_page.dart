import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/build_context_x.dart';
import '../../../../domain/entities/prayer_schedule_entity.dart';
import '../../../core/application_state/localization_provider.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../riverpod/prayer_times_provider.dart';
import '../widgets/prayer_time_card_widget.dart';

class PrayerTimePage extends ConsumerStatefulWidget {
  const PrayerTimePage({super.key});

  @override
  ConsumerState<PrayerTimePage> createState() => _PrayerTimePageState();
}

class _PrayerTimePageState extends ConsumerState<PrayerTimePage> {
  @override
  void initState() {
    super.initState();

    ref.listenManual(prayerTimesProvider, (previous, next) {
      if (next is AsyncError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error.toString())));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final prayerTimesState = ref.watch(prayerTimesProvider);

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
          child: prayerTimesState.when(
            data: (schedule) => RefreshIndicator(
              onRefresh: () => ref.read(prayerTimesProvider.notifier).refresh(),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cardWidth = _cardWidthFor(constraints.maxWidth);

                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: context.padding.page,
                    children: [
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1120),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _HeaderCard(schedule: schedule),
                              Gap(context.spacing.p20),
                              Text(
                                context.loc.dailyPrayerTimes,
                                style: context.textStyle.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              Gap(context.spacing.p8),
                              Text(
                                context.loc.apiSourceMessage(
                                  context.loc.locationLabel,
                                ),
                                style: context.textStyle.bodyLarge?.copyWith(
                                  color: context.color.textMuted,
                                ),
                              ),
                              Gap(context.spacing.p20),
                              Wrap(
                                spacing: context.spacing.p16,
                                runSpacing: context.spacing.p16,
                                children: [
                                  for (final prayer in schedule.mainPrayers)
                                    SizedBox(
                                      width: cardWidth,
                                      child: PrayerTimeCardWidget(
                                        entry: prayer,
                                      ),
                                    ),
                                ],
                              ),
                              Gap(context.spacing.p28),
                              Text(
                                context.loc.moreTimings,
                                style: context.textStyle.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Gap(context.spacing.p16),
                              Wrap(
                                spacing: context.spacing.p16,
                                runSpacing: context.spacing.p16,
                                children: [
                                  for (final prayer in schedule.supportingTimes)
                                    SizedBox(
                                      width: cardWidth,
                                      child: PrayerTimeCardWidget(
                                        entry: prayer,
                                        compact: true,
                                      ),
                                    ),
                                ],
                              ),
                              Gap(context.spacing.p28),
                              _InfoStrip(
                                items: [
                                  _InfoItem(
                                    label: context.loc.gregorian,
                                    value: schedule.readableDate,
                                  ),
                                  _InfoItem(
                                    label: context.loc.hijri,
                                    value: schedule.hijriSummary,
                                  ),
                                  _InfoItem(
                                    label: context.loc.timezone,
                                    value: schedule.timezone,
                                  ),
                                  _InfoItem(
                                    label: context.loc.method,
                                    value: schedule.methodName,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            loading: () => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LoadingIndicator(),
                  Gap(context.spacing.p16),
                  Text(context.loc.loadingPrayerTimes),
                ],
              ),
            ),
            error: (error, stackTrace) => ErrorStateWidget(
              title: context.loc.unableToLoadPrayerTimes,
              message: error.toString(),
              buttonLabel: context.loc.tryAgain,
              onPressed: () => ref.read(prayerTimesProvider.notifier).refresh(),
            ),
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

class _HeaderCard extends ConsumerWidget {
  const _HeaderCard({required this.schedule});

  final PrayerScheduleEntity schedule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.all(context.spacing.p24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.radius.xLarge),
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
                      context.loc.appTitle,
                      style: context.textStyle.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Gap(context.spacing.p12),
                    Text(
                      context.loc.appSubtitle,
                      style: context.textStyle.titleMedium?.copyWith(
                        color: const Color(0xFFE3F5EF),
                      ),
                    ),
                    Gap(context.spacing.p8),
                    Text(
                      '${schedule.readableDate} • ${schedule.hijriSummary}',
                      style: context.textStyle.bodyLarge?.copyWith(
                        color: const Color(0xFFD4ECE5),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () =>
                        ref.read(prayerTimesProvider.notifier).refresh(),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFEEF7F3),
                      foregroundColor: const Color(0xFF184E4A),
                    ),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.loc.refresh),
                  ),
                  Gap(context.spacing.p12),
                  _LanguageMenuButton(
                    onChanged: (locale) => ref
                        .read(localizationProvider.notifier)
                        .setLocale(locale),
                  ),
                ],
              ),
            ],
          ),
          Gap(context.spacing.p24),
          Wrap(
            spacing: context.spacing.p12,
            runSpacing: context.spacing.p12,
            children: [
              _FactChip(icon: Icons.public_rounded, label: schedule.timezone),
              _FactChip(icon: Icons.auto_awesome, label: schedule.methodName),
              _FactChip(
                icon: Icons.pin_drop_outlined,
                label:
                    '${schedule.latitude.toStringAsFixed(4)}, '
                    '${schedule.longitude.toStringAsFixed(4)}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LanguageMenuButton extends ConsumerWidget {
  const _LanguageMenuButton({required this.onChanged});

  final ValueChanged<Locale> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localizationProvider);

    return PopupMenuButton<Locale>(
      initialValue: locale,
      onSelected: onChanged,
      tooltip: context.loc.language,
      color: Colors.white,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.p12,
          vertical: context.spacing.p8,
        ),
        decoration: BoxDecoration(
          color: const Color(0x22FFFFFF),
          borderRadius: BorderRadius.circular(context.radius.pill),
          border: Border.all(color: const Color(0x33FFFFFF)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language, color: Colors.white, size: 18),
            Gap(context.spacing.p8),
            Text(
              _labelFor(context, locale.languageCode),
              style: context.textStyle.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: const Locale('en'),
          child: Text(context.loc.english),
        ),
        PopupMenuItem(
          value: const Locale('bn'),
          child: Text(context.loc.bangla),
        ),
        PopupMenuItem(
          value: const Locale('ar'),
          child: Text(context.loc.arabic),
        ),
      ],
    );
  }

  String _labelFor(BuildContext context, String code) {
    return switch (code) {
      'bn' => context.loc.bangla,
      'ar' => context.loc.arabic,
      _ => context.loc.english,
    };
  }
}

class _FactChip extends StatelessWidget {
  const _FactChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.p12,
        vertical: context.spacing.p8,
      ),
      decoration: BoxDecoration(
        color: const Color(0x26FFFFFF),
        borderRadius: BorderRadius.circular(context.radius.pill),
        border: Border.all(color: const Color(0x33FFFFFF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 18),
          Gap(context.spacing.p8),
          Flexible(
            child: Text(
              label,
              style: context.textStyle.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem {
  const _InfoItem({required this.label, required this.value});

  final String label;
  final String value;
}

class _InfoStrip extends StatelessWidget {
  const _InfoStrip({required this.items});

  final List<_InfoItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.spacing.p20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF7),
        borderRadius: BorderRadius.circular(context.radius.large),
        border: Border.all(color: const Color(0xFFE7DED0)),
      ),
      child: Wrap(
        spacing: context.spacing.p24,
        runSpacing: context.spacing.p12,
        children: [
          for (final item in items)
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: context.textStyle.labelLarge?.copyWith(
                    color: context.color.textMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Gap(context.spacing.p8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: Text(
                    item.value,
                    style: context.textStyle.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
