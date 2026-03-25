// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Prayer Time';

  @override
  String get appSubtitle => 'Simple daily schedule for Dhaka';

  @override
  String get dailyPrayerTimes => 'Daily Prayer Times';

  @override
  String get moreTimings => 'More Timings';

  @override
  String get gregorian => 'Gregorian';

  @override
  String get hijri => 'Hijri';

  @override
  String get timezone => 'Timezone';

  @override
  String get method => 'Method';

  @override
  String get loadingPrayerTimes => 'Loading prayer times...';

  @override
  String get unableToLoadPrayerTimes => 'Unable to load prayer times';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get refresh => 'Refresh';

  @override
  String get locationLabel => 'Dhaka';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get bangla => 'Bangla';

  @override
  String get arabic => 'Arabic';

  @override
  String apiSourceMessage(Object location) {
    return 'Prayer timings from the Aladhan API for $location.';
  }
}
