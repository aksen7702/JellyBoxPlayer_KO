import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/providers/shared_preferences_provider.dart';

class GuestModeNotifier extends Notifier<bool> {
  static const _storageKey = 'guest_mode_enabled';

  @override
  bool build() {
    final prefsAsync = ref.watch(sharedPreferencesProvider);
    return prefsAsync.valueOrNull?.getBool(_storageKey) ?? false;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await prefs.setBool(_storageKey, enabled);
  }
}

final guestModeProvider = NotifierProvider<GuestModeNotifier, bool>(
  GuestModeNotifier.new,
);
