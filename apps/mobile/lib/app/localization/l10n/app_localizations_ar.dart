// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'IRONLIFE';

  @override
  String get splashTagline => 'منصة ذكية للتمارين والتغذية وتتبع التقدم';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get homeTitle => 'IRONLIFE';

  @override
  String get homeUnderDevelopment => 'التطبيق قيد التطوير';

  @override
  String get homeUnderDevelopmentMessage =>
      'أساس التطبيق جاهز. ستُبنى الميزات تدريجياً على فروع منفصلة.';

  @override
  String get openSettings => 'الإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get themeLabel => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsNote =>
      'تفضيلات الأساس هذه محفوظة في الذاكرة حالياً وسيتم حفظها دائماً في خطوة لاحقة.';
}
