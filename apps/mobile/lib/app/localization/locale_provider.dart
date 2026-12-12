import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the selected app [Locale] (English or Arabic).
///
/// Foundation only: the value is kept in memory. Persisting it locally
/// will be added together with the local-storage step (Drift/SQLite).
class LocaleNotifier extends Notifier<Locale> {
  static const Locale english = Locale('en');
  static const Locale arabic = Locale('ar');

  @override
  Locale build() => english;

  void setLocale(Locale locale) {
    state = locale;
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);
