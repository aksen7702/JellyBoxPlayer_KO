import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/generated/l10n.dart';
import 'package:jplayer/src/core/youtube/youtube_playlist.dart';
import 'package:jplayer/src/core/youtube/youtube_service.dart';
import 'package:jplayer/src/domain/models/models.dart';

void main() {
  group('YouTubeService URL parsing', () {
    test('extracts playlist ID from playlist URL', () {
      const url =
          'https://www.youtube.com/playlist?list=PLmWqS9zbqyuYENwIlMjXbyR2-mkJg7ScT';
      expect(
        YouTubeService.extractPlaylistId(url),
        'PLmWqS9zbqyuYENwIlMjXbyR2-mkJg7ScT',
      );
    });

    test('extracts playlist ID from watch URL with list param', () {
      const url =
          'https://www.youtube.com/watch?v=dQw4w9WgXcQ&list=PLmWqS9zbqyuYENwIlMjXbyR2-mkJg7ScT';
      expect(
        YouTubeService.extractPlaylistId(url),
        'PLmWqS9zbqyuYENwIlMjXbyR2-mkJg7ScT',
      );
    });

    test('extracts video ID from youtu.be short URL', () {
      const url = 'https://youtu.be/dQw4w9WgXcQ';
      expect(YouTubeService.extractVideoId(url), 'dQw4w9WgXcQ');
    });
  });

  group('YouTubePlaylist serialization', () {
    test('round-trips through JSON and marks tracks as YouTube tracks', () {
      final track = LibraryItem(
        id: 'yt:dQw4w9WgXcQ',
        name: 'Sample Track',
        kind: ItemKind.song,
        indexNumber: 1,
        duration: const Duration(minutes: 3, seconds: 32),
        albumId: 'yt_pl:PL123',
        albumName: 'My Playlist',
        albumArtist: 'Channel',
        artists: const [ArtistRef(id: 'yt_ch:1', name: 'Channel')],
        externalIds: const {
          'youtubeVideoId': 'dQw4w9WgXcQ',
          'youtubeThumbUrl': 'https://i.ytimg.com/vi/dQw4w9WgXcQ/hqdefault.jpg',
        },
        readOnly: true,
      );

      final playlist = YouTubePlaylist(
        id: 'PL123',
        url: 'https://www.youtube.com/playlist?list=PL123',
        title: 'My Playlist',
        author: 'Channel',
        thumbnailUrl: 'https://i.ytimg.com/vi/dQw4w9WgXcQ/hqdefault.jpg',
        tracks: [track],
        updatedAt: DateTime.utc(2026, 12, 7),
      );

      final decoded = YouTubePlaylist.fromJson(playlist.toJson());
      expect(decoded.id, 'PL123');
      expect(decoded.title, 'My Playlist');
      expect(decoded.tracks, hasLength(1));
      expect(decoded.tracks.first.isYouTubeTrack, isTrue);
      expect(decoded.tracks.first.youtubeVideoId, 'dQw4w9WgXcQ');
    });
  });

  group('Korean localization (S)', () {
    test('loads Korean and English locales properly', () async {
      await S.load(const Locale('ko'));
      expect(S.current.home, '홈');
      expect(S.current.youTubeAudioPlaylists, '유튜브 오디오 재생목록');
      expect(S.current.continueWithoutServer, '서버 없이 시작하기 (유튜브 전용)');

      await S.load(const Locale('en'));
      expect(S.current.home, 'Home');
      expect(S.current.youTubeAudioPlaylists, 'YouTube Audio Playlists');
    });
  });
}
