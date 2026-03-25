import 'package:flutter/material.dart';

import '../gen/l10n/app_localizations.dart';
import '../../presentation/core/theme/app_colors.dart';
import '../../presentation/core/theme/app_padding.dart';
import '../../presentation/core/theme/app_radius.dart';
import '../../presentation/core/theme/app_spacing.dart';

extension BuildContextX on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this);

  AppColors get color => Theme.of(this).extension<AppColors>()!;

  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;

  AppRadius get radius => Theme.of(this).extension<AppRadius>()!;

  AppPadding get padding => AppPadding(spacing);

  TextTheme get textStyle => Theme.of(this).textTheme;
}
