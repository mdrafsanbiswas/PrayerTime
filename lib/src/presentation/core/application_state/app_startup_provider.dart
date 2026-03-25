import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/dependency_injection.dart';
import 'localization_provider.dart';

part 'app_startup_provider.g.dart';

@riverpod
Future<void> appStartup(Ref ref) async {
  await ref.read(cacheServiceProvider.future);
  await ref.read(localizationProvider.notifier).restoreLocale();
}
