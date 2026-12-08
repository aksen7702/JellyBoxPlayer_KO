import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:jplayer/src/core/youtube/youtube_playlist.dart';
import 'package:jplayer/src/data/backend/stream_source.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class _CachedStream {
  const _CachedStream(this.source, this.expiresAt);

  final StreamSource source;
  final DateTime expiresAt;
}

class YouTubeService {
  YouTubeService({YoutubeExplode? client, Dio? dio})
    : _yt = client ?? YoutubeExplode(),
      _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
              headers: const {
                'User-Agent':
                    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) '
                    'AppleWebKit/537.36 (KHTML, like Gecko) '
                    'Chrome/131.0.0.0 Safari/537.36',
                'Accept-Language': 'ko-KR,ko;q=0.9,en-US;q=0.8,en;q=0.7',
              },
            ),
          );

  final YoutubeExplode _yt;
  final Dio _dio;
  final Map<String, _CachedStream> _streamCache = {};

  static const _streamCacheTtl = Duration(minutes: 25);
  static const _maxPlaylistPages = 50; // Up to ~5000 tracks per playlist

  static String? extractPlaylistId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.queryParameters.containsKey('list')) {
      final listId = uri.queryParameters['list'];
      if (listId != null && listId.isNotEmpty) return listId;
    }
    return PlaylistId.parsePlaylistId(trimmed);
  }

  static String? extractVideoId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    return VideoId.parseVideoId(trimmed);
  }

  Future<YouTubePlaylist> fetchFromUrl(String inputUrl) async {
    final trimmed = inputUrl.trim();
    final playlistId = extractPlaylistId(trimmed);
    if (playlistId != null) {
      return _fetchPlaylist(playlistId, trimmed);
    }

    final videoId = extractVideoId(trimmed);
    if (videoId != null) {
      return _fetchSingleVideo(videoId, trimmed);
    }

    throw const FormatException('Invalid YouTube URL');
  }

  Future<YouTubePlaylist> _fetchPlaylist(
    String playlistId,
    String sourceUrl,
  ) async {
    String playlistTitle = 'YouTube Playlist';
    String playlistAuthor = 'YouTube';
    String? playlistThumb;

    try {
      final playlist = await _yt.playlists.get(playlistId);
      if (playlist.title.isNotEmpty) playlistTitle = playlist.title;
      if (playlist.author.isNotEmpty) playlistAuthor = playlist.author;
      if (playlist.thumbnails.highResUrl.isNotEmpty) {
        playlistThumb = playlist.thumbnails.highResUrl;
      }
    } on Object {
      // Fallback to HTML metadata below
    }

    var tracks = <LibraryItem>[];
    try {
      final videos = await _yt.playlists.getVideos(playlistId).toList();
      tracks = [
        for (var i = 0; i < videos.length; i++)
          _videoToLibraryItem(
            videos[i],
            index: i + 1,
            albumId: 'yt_pl:$playlistId',
            albumName: playlistTitle,
          ),
      ];
    } on Object {
      // Fallback to ytInitialData lockupViewModel parser below
    }

    if (tracks.isEmpty) {
      final parsed = await _fetchPlaylistViaWeb(
        playlistId,
        fallbackTitle: playlistTitle,
      );
      if (parsed.title != null && parsed.title!.isNotEmpty) {
        playlistTitle = parsed.title!;
      }
      if (parsed.author != null && parsed.author!.isNotEmpty) {
        playlistAuthor = parsed.author!;
      }
      tracks = parsed.tracks;
    }

    playlistThumb ??= tracks.firstOrNull?.youtubeThumbUrl;

    return YouTubePlaylist(
      id: playlistId,
      url: sourceUrl,
      title: playlistTitle,
      author: playlistAuthor,
      thumbnailUrl: playlistThumb,
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
  }

  Future<({String? title, String? author, List<LibraryItem> tracks})>
  _fetchPlaylistViaWeb(
    String playlistId, {
    required String fallbackTitle,
  }) async {
    final resp = await _dio.get<String>(
      'https://www.youtube.com/playlist',
      queryParameters: {'list': playlistId},
    );
    final html = resp.data ?? '';
    final initialData = _extractYtInitialData(html);
    if (initialData == null) {
      return (title: null, author: null, tracks: const <LibraryItem>[]);
    }

    String? title;
    String? author;
    final header = _findFirstKey(initialData, 'playlistMetadataRenderer');
    if (header is Map<String, dynamic>) {
      title = header['title'] as String?;
    }
    final resolvedTitle = (title != null && title.isNotEmpty)
        ? title
        : fallbackTitle;

    final tracks = <LibraryItem>[];
    final seenIds = <String>{};

    void collectFromJson(dynamic root) {
      final lockups = <Map<String, dynamic>>[];
      _collectKey(root, 'lockupViewModel', lockups);
      for (final lockup in lockups) {
        final item = _lockupToLibraryItem(
          lockup,
          index: tracks.length + 1,
          albumId: 'yt_pl:$playlistId',
          albumName: resolvedTitle,
        );
        if (item != null && seenIds.add(item.id)) {
          tracks.add(item);
        }
      }

      if (lockups.isEmpty) {
        final legacy = <Map<String, dynamic>>[];
        _collectKey(root, 'playlistVideoRenderer', legacy);
        for (final renderer in legacy) {
          final item = _legacyRendererToLibraryItem(
            renderer,
            index: tracks.length + 1,
            albumId: 'yt_pl:$playlistId',
            albumName: resolvedTitle,
          );
          if (item != null && seenIds.add(item.id)) {
            tracks.add(item);
          }
        }
      }
    }

    collectFromJson(initialData);

    var continuation = _extractContinuationToken(initialData);
    var page = 1;
    while (continuation != null && page < _maxPlaylistPages) {
      page++;
      try {
        final nextResp = await _dio.post<Map<String, dynamic>>(
          'https://www.youtube.com/youtubei/v1/browse',
          data: {
            'context': {
              'client': {
                'clientName': 'WEB',
                'clientVersion': '2.20250101.00.00',
              },
            },
            'continuation': continuation,
          },
        );
        final nextData = nextResp.data;
        if (nextData == null) break;
        final before = tracks.length;
        collectFromJson(nextData);
        if (tracks.length == before) break;
        continuation = _extractContinuationToken(nextData);
      } on Object {
        break;
      }
    }

    return (title: title, author: author, tracks: tracks);
  }

  static Map<String, dynamic>? _extractYtInitialData(String html) {
    const marker = 'var ytInitialData = ';
    final start = html.indexOf(marker);
    if (start < 0) return null;
    final jsonStart = start + marker.length;
    final end = html.indexOf(';</script>', jsonStart);
    if (end < 0) return null;
    try {
      final decoded = jsonDecode(html.substring(jsonStart, end));
      return decoded is Map<String, dynamic> ? decoded : null;
    } on Object {
      return null;
    }
  }

  static dynamic _findFirstKey(dynamic node, String key) {
    if (node is Map<String, dynamic>) {
      if (node.containsKey(key)) return node[key];
      for (final value in node.values) {
        final found = _findFirstKey(value, key);
        if (found != null) return found;
      }
    } else if (node is List) {
      for (final item in node) {
        final found = _findFirstKey(item, key);
        if (found != null) return found;
      }
    }
    return null;
  }

  static void _collectKey(
    dynamic node,
    String key,
    List<Map<String, dynamic>> out,
  ) {
    if (node is Map<String, dynamic>) {
      final hit = node[key];
      if (hit is Map<String, dynamic>) {
        out.add(hit);
      }
      for (final value in node.values) {
        _collectKey(value, key, out);
      }
    } else if (node is List) {
      for (final item in node) {
        _collectKey(item, key, out);
      }
    }
  }

  static String? _extractContinuationToken(dynamic node) {
    final conts = <Map<String, dynamic>>[];
    _collectKey(node, 'continuationItemViewModel', conts);
    for (final c in conts) {
      final token =
          ((c['continuationCommand'] as Map?)?['innertubeCommand']
                  as Map?)?['continuationCommand']?['token']
              as String?;
      if (token != null && token.isNotEmpty) return token;
    }
    final legacyConts = <Map<String, dynamic>>[];
    _collectKey(node, 'continuationEndpoint', legacyConts);
    for (final c in legacyConts) {
      final token = (c['continuationCommand'] as Map?)?['token'] as String?;
      if (token != null && token.isNotEmpty) return token;
    }
    return null;
  }

  static LibraryItem? _lockupToLibraryItem(
    Map<String, dynamic> lockup, {
    required int index,
    required String albumId,
    required String albumName,
  }) {
    final videoId = lockup['contentId'] as String?;
    if (videoId == null || videoId.isEmpty) return null;

    final meta =
        (lockup['metadata'] as Map?)?['lockupMetadataViewModel'] as Map?;
    final title = (meta?['title'] as Map?)?['content'] as String?;
    if (title == null || title.isEmpty) return null;

    String author = 'YouTube';
    final rows =
        ((meta?['metadata'] as Map?)?['contentMetadataViewModel']
                as Map?)?['metadataRows']
            as List?;
    if (rows != null && rows.isNotEmpty) {
      final parts = (rows.first as Map?)?['metadataParts'] as List?;
      final firstText =
          ((parts?.firstOrNull as Map?)?['text'] as Map?)?['content']
              as String?;
      if (firstText != null && firstText.isNotEmpty) {
        author = firstText;
      }
    }

    String thumb = 'https://i.ytimg.com/vi/$videoId/hqdefault.jpg';
    final thumbVm =
        (lockup['contentImage'] as Map?)?['thumbnailViewModel'] as Map?;
    final sources = (thumbVm?['image'] as Map?)?['sources'] as List?;
    final lastUrl = (sources?.lastOrNull as Map?)?['url'] as String?;
    if (lastUrl != null && lastUrl.isNotEmpty) {
      thumb = lastUrl;
    }

    var duration = Duration.zero;
    final overlays = thumbVm?['overlays'] as List?;
    if (overlays != null) {
      for (final ov in overlays) {
        final badges =
            ((ov as Map?)?['thumbnailBottomOverlayViewModel'] as Map?)?['badges']
                as List?;
        if (badges != null && badges.isNotEmpty) {
          final durText =
              ((badges.first as Map?)?['thumbnailBadgeViewModel']
                      as Map?)?['text']
                  as String?;
          if (durText != null) {
            duration = _parseDurationText(durText);
            break;
          }
        }
      }
    }

    return LibraryItem(
      id: 'yt:$videoId',
      name: title,
      kind: ItemKind.song,
      indexNumber: index,
      duration: duration,
      albumId: albumId,
      albumName: albumName,
      albumArtist: author,
      artists: [ArtistRef(id: 'yt_ch:$videoId', name: author)],
      externalIds: {
        'youtubeVideoId': videoId,
        'youtubeThumbUrl': thumb,
      },
      readOnly: true,
    );
  }

  static LibraryItem? _legacyRendererToLibraryItem(
    Map<String, dynamic> renderer, {
    required int index,
    required String albumId,
    required String albumName,
  }) {
    final videoId = renderer['videoId'] as String?;
    if (videoId == null || videoId.isEmpty) return null;
    final runs = (renderer['title'] as Map?)?['runs'] as List?;
    final title = (runs?.firstOrNull as Map?)?['text'] as String?;
    if (title == null || title.isEmpty) return null;

    final bylineRuns = (renderer['shortBylineText'] as Map?)?['runs'] as List?;
    final author =
        (bylineRuns?.firstOrNull as Map?)?['text'] as String? ?? 'YouTube';
    final durText =
        (renderer['lengthText'] as Map?)?['simpleText'] as String? ?? '';
    final thumbs = (renderer['thumbnail'] as Map?)?['thumbnails'] as List?;
    final thumb =
        (thumbs?.lastOrNull as Map?)?['url'] as String? ??
        'https://i.ytimg.com/vi/$videoId/hqdefault.jpg';

    return LibraryItem(
      id: 'yt:$videoId',
      name: title,
      kind: ItemKind.song,
      indexNumber: index,
      duration: _parseDurationText(durText),
      albumId: albumId,
      albumName: albumName,
      albumArtist: author,
      artists: [ArtistRef(id: 'yt_ch:$videoId', name: author)],
      externalIds: {
        'youtubeVideoId': videoId,
        'youtubeThumbUrl': thumb,
      },
      readOnly: true,
    );
  }

  static Duration _parseDurationText(String text) {
    final parts = text.trim().split(':').map(int.tryParse).toList();
    if (parts.any((p) => p == null)) return Duration.zero;
    if (parts.length == 2) {
      return Duration(minutes: parts[0]!, seconds: parts[1]!);
    }
    if (parts.length == 3) {
      return Duration(hours: parts[0]!, minutes: parts[1]!, seconds: parts[2]!);
    }
    return Duration.zero;
  }

  Future<YouTubePlaylist> _fetchSingleVideo(
    String videoId,
    String sourceUrl,
  ) async {
    final video = await _yt.videos.get(videoId);
    final track = _videoToLibraryItem(
      video,
      index: 1,
      albumId: 'yt_pl:vid_$videoId',
      albumName: video.title,
    );
    return YouTubePlaylist(
      id: 'vid_$videoId',
      url: sourceUrl,
      title: video.title,
      author: video.author,
      thumbnailUrl: video.thumbnails.highResUrl,
      tracks: [track],
      updatedAt: DateTime.now(),
    );
  }

  LibraryItem _videoToLibraryItem(
    Video video, {
    required int index,
    required String albumId,
    required String albumName,
  }) {
    final videoId = video.id.value;
    final channelId = video.channelId.value;
    final thumb = video.thumbnails.highResUrl.isNotEmpty
        ? video.thumbnails.highResUrl
        : video.thumbnails.mediumResUrl;
    return LibraryItem(
      id: 'yt:$videoId',
      name: video.title,
      kind: ItemKind.song,
      indexNumber: index,
      duration: video.duration ?? Duration.zero,
      albumId: albumId,
      albumName: albumName,
      albumArtist: video.author,
      artists: [
        ArtistRef(
          id: 'yt_ch:$channelId',
          name: video.author,
        ),
      ],
      externalIds: {
        'youtubeVideoId': videoId,
        if (thumb.isNotEmpty) 'youtubeThumbUrl': thumb,
      },
      readOnly: true,
    );
  }

  Future<StreamSource> resolveAudioStream(String videoId) async {
    final cached = _streamCache[videoId];
    if (cached != null && DateTime.now().isBefore(cached.expiresAt)) {
      return cached.source;
    }

    StreamManifest? manifest;
    Object? lastError;

    // Prefer PO-tokenless / non-JS-challenge clients first for fast, 403-free audio playback.
    final fastClients = [
      YoutubeApiClient.androidSdkless,
      YoutubeApiClient.androidVr,
      YoutubeApiClient.ios,
      YoutubeApiClient.androidMusic,
      YoutubeApiClient.mediaConnect,
      YoutubeApiClient.android,
    ];

    for (final client in fastClients) {
      try {
        final candidate = await _yt.videos.streamsClient.getManifest(
          videoId,
          ytClients: [client],
          requireWatchPage: false,
        );
        if (candidate.audioOnly.isNotEmpty || candidate.muxed.isNotEmpty) {
          manifest = candidate;
          break;
        }
      } on Object catch (error) {
        lastError = error;
      }
    }

    if (manifest == null) {
      for (final client in [
        YoutubeApiClient.androidSdkless,
        YoutubeApiClient.tv,
      ]) {
        try {
          final candidate = await _yt.videos.streamsClient.getManifest(
            videoId,
            ytClients: [client],
          );
          if (candidate.audioOnly.isNotEmpty || candidate.muxed.isNotEmpty) {
            manifest = candidate;
            break;
          }
        } on Object catch (error) {
          lastError = error;
        }
      }
    }

    if (manifest == null) {
      throw StateError(
        'No playable stream available for $videoId'
        '${lastError != null ? ': $lastError' : ''}',
      );
    }

    final StreamInfo best;
    if (manifest.audioOnly.isNotEmpty) {
      best = manifest.audioOnly.withHighestBitrate();
    } else if (manifest.muxed.isNotEmpty) {
      best = manifest.muxed.withHighestBitrate();
    } else {
      throw StateError('No audio-only or muxed stream available for $videoId');
    }

    final container = best.container.name.toLowerCase();
    final mimeType = best.codec.mimeType;

    final source = StreamSource(
      uri: best.url,
      isHls: false,
      outputContainer: container,
      mimeType: mimeType,
    );
    _streamCache[videoId] = _CachedStream(
      source,
      DateTime.now().add(_streamCacheTtl),
    );
    return source;
  }

  void dispose() {
    _yt.close();
    _dio.close();
  }
}
