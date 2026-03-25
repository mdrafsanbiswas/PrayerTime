// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'নামাজের সময়';

  @override
  String get appSubtitle => 'ঢাকার জন্য সহজ দৈনিক সময়সূচি';

  @override
  String get dailyPrayerTimes => 'দৈনিক নামাজের সময়';

  @override
  String get moreTimings => 'অতিরিক্ত সময়সূচি';

  @override
  String get gregorian => 'ইংরেজি তারিখ';

  @override
  String get hijri => 'হিজরি';

  @override
  String get timezone => 'টাইমজোন';

  @override
  String get method => 'পদ্ধতি';

  @override
  String get loadingPrayerTimes => 'নামাজের সময় লোড হচ্ছে...';

  @override
  String get unableToLoadPrayerTimes => 'নামাজের সময় লোড করা যায়নি';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get locationLabel => 'ঢাকা';

  @override
  String get language => 'ভাষা';

  @override
  String get english => 'ইংরেজি';

  @override
  String get bangla => 'বাংলা';

  @override
  String get arabic => 'আরবি';

  @override
  String apiSourceMessage(Object location) {
    return '$location এর জন্য Aladhan API থেকে নামাজের সময়।';
  }
}
