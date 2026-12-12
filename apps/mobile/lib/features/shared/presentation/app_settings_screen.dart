import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ironlife/app/localization/l10n/app_localizations.dart';
import 'package:ironlife/app/localization/locale_provider.dart';
import 'package:ironlife/app/theme/theme_mode_provider.dart';
import 'package:ironlife/core/constants/app_constants.dart';

/// Foundation settings screen used to verify theme and language switching.
/// It is not the production profile/settings feature.
class AppSettingsScreen extends ConsumerWidget {
  const AppSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  l10n.themeLabel,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                SegmentedButton<ThemeMode>(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.system,
                      label: Text(l10n.themeSystem),
                      icon: const Icon(Icons.brightness_auto),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      label: Text(l10n.themeLight),
                      icon: const Icon(Icons.light_mode),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      label: Text(l10n.themeDark),
                      icon: const Icon(Icons.dark_mode),
                    ),
                  ],
                  selected: {themeMode},
                  onSelectionChanged: (Set<ThemeMode> selection) {
                    ref
                        .read(themeModeProvider.notifier)
                        .setMode(selection.first);
                  },
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.languageLabel,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                SegmentedButton<Locale>(
                  segments: [
                    ButtonSegment(
                      value: LocaleNotifier.english,
                      label: Text(l10n.languageEnglish),
                    ),
                    ButtonSegment(
                      value: LocaleNotifier.arabic,
                      label: Text(l10n.languageArabic),
                    ),
                  ],
                  selected: {locale},
                  onSelectionChanged: (Set<Locale> selection) {
                    ref
                        .read(localeProvider.notifier)
                        .setLocale(selection.first);
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.settingsNote,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
