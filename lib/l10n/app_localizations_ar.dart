// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تطبيق الطقس';

  @override
  String get searchHint => 'ابحث عن مدينة...';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get windSpeed => 'سرعة الرياح';

  @override
  String get chanceOfRain => 'احتمال المطر';

  @override
  String get today => 'اليوم';

  @override
  String get sevenDays => '٧ أيام';

  @override
  String get offlineWarning => 'أوفلاين: يتم عرض البيانات المخزنة مؤقتًا.';

  @override
  String get tomorrow => 'غداً';

  @override
  String get errorMessage => 'حدث خطأ، حاول مرة أخرى.';

  @override
  String get cityNotFound => 'المدينة غير موجودة. يرجى تجربة اسم آخر.';

  @override
  String get noInternet => 'لا يوجد اتصال بالإنترنت.';

  @override
  String kmh(String speed) {
    return '$speed كم/ساعة';
  }

  @override
  String get hourlyForecast => 'الطقس بالساعة';
}
