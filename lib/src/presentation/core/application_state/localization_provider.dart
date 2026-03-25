import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../data/services/cache/cache_key.dart';

part 'localization_provider.g.dart';

@Riverpod(keepAlive: true)
class Localization extends _$Localization {
  @override
  Locale build() {
    return const Locale('en');
  }

  Future<void> restoreLocale() async {
    final cache = await ref.read(cacheServiceProvider.future);
    final savedLanguage = await cache.readString(CacheKey.language);

    if (savedLanguage == null || savedLanguage.isEmpty) {
      return;
    }

    state = Locale(savedLanguage);
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;

    final cache = await ref.read(cacheServiceProvider.future);
    await cache.writeString(CacheKey.language, locale.languageCode);
  }
}
