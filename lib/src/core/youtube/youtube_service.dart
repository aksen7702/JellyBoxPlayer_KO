import 'dart:async';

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
  YouTubeService({YoutubeExplode? client}) : _yt = client ?? YoutubeExplode();

  final YoutubeExplode _yt;
  final Map<String, _CachedStream> _streamCache = {};

  static const _streamCacheTtl = Duration(minutes: 25);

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
    final playlist = await _yt.playlists.get(playlistId);
    final videos = await _yt.playlists.getVideos(playlistId).toList();
    final playlistTitle = playlist.title.isNotEmpty
        ? playlist.title
        : 'YouTube Playlist';
    final playlistThumb = playlist.thumbnails.highResUrl.isNotEmpty
        ? playlist.thumbnails.highResUrl
        : videos.firstOrNull?.thumbnails.highResUrl;

    final tracks = <LibraryItem>[
      for (var i = 0; i < videos.length; i++)
        _videoToLibraryItem(
          videos[i],
          index: i + 1,
          albumId: 'yt_pl:$playlistId',
          albumName: playlistTitle,
        ),
    ];

    return YouTubePlaylist(
      id: playlistId,
      url: sourceUrl,
      title: playlistTitle,
      author: playlist.author.isNotEmpty ? playlist.author : 'YouTube',
      thumbnailUrl: playlistThumb,
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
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

    StreamManifest manifest;
    try {
      manifest = await _yt.videos.streamsClient.getManifest(
        videoId,
        ytClients: [
          YoutubeApiClient.ios,
          YoutubeApiClient.androidVr,
          YoutubeApiClient.tv,
        ],
      );
    } on Object {
      manifest = await _yt.videos.streamsClient.getManifest(videoId);
    }

    final audioOnly = manifest.audioOnly;
    if (audioOnly.isEmpty) {
      throw StateError('No audio-only stream available for $videoId');
    }
    final best = audioOnly.withHighestBitrate();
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
  }
}
