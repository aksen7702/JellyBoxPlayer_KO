import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/providers/shared_preferences_provider.dart';

class LocaleNotifier extends Notifier<Locale> {
  static const _storageKey = 'app_locale';

  @override
  Locale build() {
    final prefs = ref.watch(sharedPreferencesProvider).valueOrNull;
    final code = prefs?.getString(_storageKey);
    if (code == 'en') return const Locale('en');
    return const Locale('ko');
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await prefs.setString(_storageKey, locale.languageCode);
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);
