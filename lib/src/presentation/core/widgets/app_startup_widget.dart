import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../../core/extensions/build_context_x.dart';
import '../../features/prayer_time/view/prayer_time_page.dart';
import '../application_state/app_startup_provider.dart';
import 'error_state_widget.dart';
import 'loading_indicator.dart';

class AppStartupWidget extends ConsumerWidget {
  const AppStartupWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startupState = ref.watch(appStartupProvider);

    return startupState.when(
      data: (_) => const PrayerTimePage(),
      loading: () => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LoadingIndicator(),
              Gap(context.spacing.p16),
              Text(context.loc.loadingPrayerTimes),
            ],
          ),
        ),
      ),
      error: (error, stackTrace) => Scaffold(
        body: ErrorStateWidget(
          title: context.loc.unableToLoadPrayerTimes,
          message: error.toString(),
          buttonLabel: context.loc.tryAgain,
          onPressed: () => ref.invalidate(appStartupProvider),
        ),
      ),
    );
  }
}
