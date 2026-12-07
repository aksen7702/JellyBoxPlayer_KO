import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/core/youtube/youtube_playlist.dart';
import 'package:jplayer/src/core/youtube/youtube_service.dart';
import 'package:jplayer/src/data/providers/shared_preferences_provider.dart';

final youtubeServiceProvider = Provider<YouTubeService>((ref) {
  final service = YouTubeService();
  ref.onDispose(service.dispose);
  return service;
});

class YouTubePlaylistsNotifier extends Notifier<List<YouTubePlaylist>> {
  static const _storageKey = 'youtube_playlists_v1';

  @override
  List<YouTubePlaylist> build() {
    final prefsAsync = ref.watch(sharedPreferencesProvider);
    final raw = prefsAsync.valueOrNull?.getString(_storageKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => YouTubePlaylist.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } on Object catch (error) {
      debugPrint('[YouTube] Failed to load playlists: $error');
      return const [];
    }
  }

  Future<YouTubePlaylist> addFromUrl(String url) async {
    final playlist = await ref.read(youtubeServiceProvider).fetchFromUrl(url);
    final updated = [
      playlist,
      for (final existing in state)
        if (existing.id != playlist.id) existing,
    ];
    state = updated;
    await _persist(updated);
    return playlist;
  }

  Future<YouTubePlaylist?> refreshPlaylist(String id) async {
    final existing = state.where((p) => p.id == id).firstOrNull;
    if (existing == null) return null;
    final refreshed = await ref
        .read(youtubeServiceProvider)
        .fetchFromUrl(existing.url);
    final updated = [
      for (final item in state) item.id == id ? refreshed : item,
    ];
    state = updated;
    await _persist(updated);
    return refreshed;
  }

  Future<void> removePlaylist(String id) async {
    final updated = [
      for (final item in state)
        if (item.id != id) item,
    ];
    state = updated;
    await _persist(updated);
  }

  Future<void> _persist(List<YouTubePlaylist> playlists) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    final encoded = jsonEncode([for (final p in playlists) p.toJson()]);
    await prefs.setString(_storageKey, encoded);
  }
}

final youtubePlaylistsProvider =
    NotifierProvider<YouTubePlaylistsNotifier, List<YouTubePlaylist>>(
  YouTubePlaylistsNotifier.new,
);
