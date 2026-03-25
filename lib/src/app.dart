import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/extensions/build_context_x.dart';
import 'core/gen/l10n/app_localizations.dart';
import 'presentation/core/application_state/localization_provider.dart';
import 'presentation/core/router/router.dart';
import 'presentation/core/theme/app_theme.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localizationProvider);
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'Prayer Time',
      debugShowCheckedModeBanner: false,
      locale: locale,
      routerConfig: router,
      theme: AppTheme.light(),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      onGenerateTitle: (context) => context.loc.appTitle,
    );
  }
}
