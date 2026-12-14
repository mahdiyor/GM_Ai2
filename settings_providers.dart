import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/preferences.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final saved = ref.watch(preferencesProvider).getString('theme');
    return ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }

  void select(ThemeMode mode) {
    state = mode;
    ref.read(preferencesProvider).setString('theme', mode.name);
  }
}

/// null follows the device language.
class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() {
    final code = ref.watch(preferencesProvider).getString('locale');
    return code == null ? null : Locale(code);
  }

  void select(Locale? locale) {
    state = locale;
    final preferences = ref.read(preferencesProvider);
    if (locale == null) {
      preferences.remove('locale');
    } else {
      preferences.setString('locale', locale.languageCode);
    }
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
final localeProvider =
    NotifierProvider<LocaleNotifier, Locale?>(LocaleNotifier.new);
