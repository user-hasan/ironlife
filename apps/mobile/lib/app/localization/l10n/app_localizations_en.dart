// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'IRONLIFE';

  @override
  String get splashTagline => 'Smart Fitness & Training Platform';

  @override
  String get continueLabel => 'Continue';

  @override
  String get homeTitle => 'IRONLIFE';

  @override
  String get homeUnderDevelopment => 'The app is under development';

  @override
  String get homeUnderDevelopmentMessage =>
      'The foundation is ready. Features will be built incrementally on separate branches.';

  @override
  String get openSettings => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsNote =>
      'These foundation preferences are kept in memory for now and will be persisted in a later step.';
}
