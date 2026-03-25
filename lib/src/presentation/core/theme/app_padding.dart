import 'package:flutter/widgets.dart';

import 'app_spacing.dart';

final class AppPadding {
  const AppPadding(this.spacing);

  final AppSpacing spacing;

  EdgeInsets get page => EdgeInsets.all(spacing.p20);
  EdgeInsets get card => EdgeInsets.all(spacing.p20);
  EdgeInsets get compactCard =>
      EdgeInsets.symmetric(horizontal: spacing.p16, vertical: spacing.p12);
}
