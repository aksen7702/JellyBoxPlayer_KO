import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/providers/shared_preferences_provider.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:path/path.dart' as p;

class LocalMusicNotifier extends Notifier<List<LibraryItem>> {
  static const _storageKey = 'local_audio_tracks_v1';
  static const supportedExtensions = <String>[
    'mp3',
    'm4a',
    'aac',
    'flac',
    'ogg',
    'opus',
    'wav',
    'wma',
  ];

  @override
  List<LibraryItem> build() {
    final prefsAsync = ref.watch(sharedPreferencesProvider);
    final raw = prefsAsync.valueOrNull?.getString(_storageKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => LibraryItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } on Object catch (error) {
      debugPrint('[LocalMusic] Failed to load tracks: $error');
      return const [];
    }
  }

  Future<int> pickAndAddFiles() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: supportedExtensions,
    );
    if (files.isEmpty) return 0;

    final paths = <String>[
      for (final file in files)
        if (file.path != null && file.path!.isNotEmpty) file.path!,
    ];
    return addFilePaths(paths);
  }

  Future<int> pickAndAddFolder() async {
    final dirPath = await FilePicker.getDirectoryPath();
    if (dirPath == null || dirPath.isEmpty) return 0;

    final dir = Directory(dirPath);
    if (!await dir.exists()) return 0;

    final paths = <String>[];
    await for (final entity in dir.list(recursive: true, followLinks: false)) {
      if (entity is! File) continue;
      final ext = p.extension(entity.path).toLowerCase().replaceFirst('.', '');
      if (supportedExtensions.contains(ext)) {
        paths.add(entity.path);
      }
    }
    paths.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return addFilePaths(paths);
  }

  Future<int> addFilePaths(List<String> paths) async {
    if (paths.isEmpty) return 0;
    final existingByPath = <String, LibraryItem>{
      for (final item in state)
        if (item.localAudioFilePath != null) item.localAudioFilePath!: item,
    };

    var addedCount = 0;
    final next = List<LibraryItem>.from(state);
    for (final filePath in paths) {
      if (existingByPath.containsKey(filePath)) continue;
      final item = _pathToLibraryItem(filePath, index: next.length + 1);
      existingByPath[filePath] = item;
      next.add(item);
      addedCount++;
    }

    if (addedCount > 0) {
      state = next;
      await _persist(next);
    }
    return addedCount;
  }

  Future<void> removeTrack(String id) async {
    final updated = [
      for (final item in state)
        if (item.id != id) item,
    ];
    state = updated;
    await _persist(updated);
  }

  Future<void> clearAll() async {
    state = const [];
    await _persist(const []);
  }

  static LibraryItem _pathToLibraryItem(String filePath, {required int index}) {
    final idHash = sha1.convert(utf8.encode(filePath)).toString().substring(0, 16);
    final fileName = p.basenameWithoutExtension(filePath);
    final folderName = p.basename(p.dirname(filePath));
    return LibraryItem(
      id: 'local:$idHash',
      name: fileName.isNotEmpty ? fileName : p.basename(filePath),
      kind: ItemKind.song,
      indexNumber: index,
      path: filePath,
      albumId: 'local_album:all',
      albumName: folderName.isNotEmpty ? folderName : 'Local Music',
      albumArtist: 'Local File',
      artists: const [ArtistRef(id: 'local_artist:device', name: 'Local File')],
      externalIds: {'localFilePath': filePath},
      readOnly: true,
    );
  }

  static LibraryItem localPlaylistItem() => const LibraryItem(
    id: 'local_pl:all',
    name: 'Local Music',
    kind: ItemKind.playlist,
    albumArtist: 'Local File',
    readOnly: true,
  );

  Future<void> _persist(List<LibraryItem> items) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    final encoded = jsonEncode([for (final item in items) item.toJson()]);
    await prefs.setString(_storageKey, encoded);
  }
}

final localMusicProvider =
    NotifierProvider<LocalMusicNotifier, List<LibraryItem>>(
  LocalMusicNotifier.new,
);
