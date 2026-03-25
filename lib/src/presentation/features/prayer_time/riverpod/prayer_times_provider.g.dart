// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_times_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrayerTimes)
const prayerTimesProvider = PrayerTimesProvider._();

final class PrayerTimesProvider
    extends $AsyncNotifierProvider<PrayerTimes, PrayerScheduleEntity> {
  const PrayerTimesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prayerTimesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prayerTimesHash();

  @$internal
  @override
  PrayerTimes create() => PrayerTimes();
}

String _$prayerTimesHash() => r'b055274595591bb93bad1378549659cc886608d0';

abstract class _$PrayerTimes extends $AsyncNotifier<PrayerScheduleEntity> {
  FutureOr<PrayerScheduleEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<PrayerScheduleEntity>, PrayerScheduleEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PrayerScheduleEntity>,
                PrayerScheduleEntity
              >,
              AsyncValue<PrayerScheduleEntity>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
