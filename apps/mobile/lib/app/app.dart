import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ironlife/app/localization/l10n/app_localizations.dart';
import 'package:ironlife/app/localization/locale_provider.dart';
import 'package:ironlife/app/routes/app_router.dart';
import 'package:ironlife/app/theme/app_theme.dart';
import 'package:ironlife/app/theme/theme_mode_provider.dart';
import 'package:ironlife/core/constants/app_constants.dart';

/// Root application widget: theme, localization and routing are wired
/// here so `main.dart` stays a thin entry point.
class IronlifeApp extends ConsumerWidget {
  const IronlifeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      locale: ref.watch(localeProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
