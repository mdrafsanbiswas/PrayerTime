// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مواقيت الصلاة';

  @override
  String get appSubtitle => 'جدول يومي بسيط لمدينة دكا';

  @override
  String get dailyPrayerTimes => 'مواقيت الصلاة اليومية';

  @override
  String get moreTimings => 'أوقات إضافية';

  @override
  String get gregorian => 'الميلادي';

  @override
  String get hijri => 'الهجري';

  @override
  String get timezone => 'المنطقة الزمنية';

  @override
  String get method => 'الطريقة';

  @override
  String get loadingPrayerTimes => 'جار تحميل مواقيت الصلاة...';

  @override
  String get unableToLoadPrayerTimes => 'تعذر تحميل مواقيت الصلاة';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get refresh => 'تحديث';

  @override
  String get locationLabel => 'دكا';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get bangla => 'البنغالية';

  @override
  String get arabic => 'العربية';

  @override
  String apiSourceMessage(Object location) {
    return 'مواقيت الصلاة من واجهة Aladhan API لمدينة $location.';
  }
}
