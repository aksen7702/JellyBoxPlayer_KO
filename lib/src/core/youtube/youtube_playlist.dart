import 'package:jplayer/src/domain/models/models.dart';

class YouTubePlaylist {
  const YouTubePlaylist({
    required this.id,
    required this.url,
    required this.title,
    required this.author,
    required this.tracks,
    required this.updatedAt,
    this.thumbnailUrl,
  });

  final String id;
  final String url;
  final String title;
  final String author;
  final String? thumbnailUrl;
  final List<LibraryItem> tracks;
  final DateTime updatedAt;

  LibraryItem toPlaylistLibraryItem() => LibraryItem(
    id: 'yt_pl:$id',
    name: title,
    kind: ItemKind.playlist,
    albumArtist: author,
    externalIds: {
      'youtubePlaylistId': id,
      if (thumbnailUrl != null) 'youtubeThumbUrl': thumbnailUrl!,
    },
    readOnly: true,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'url': url,
    'title': title,
    'author': author,
    'thumbnailUrl': thumbnailUrl,
    'updatedAt': updatedAt.toIso8601String(),
    'tracks': [for (final track in tracks) track.toJson()],
  };

  static YouTubePlaylist fromJson(Map<String, dynamic> json) => YouTubePlaylist(
    id: json['id'] as String,
    url: json['url'] as String,
    title: json['title'] as String,
    author: json['author'] as String? ?? 'YouTube',
    thumbnailUrl: json['thumbnailUrl'] as String?,
    updatedAt:
        DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
        DateTime.now(),
    tracks: (json['tracks'] as List<dynamic>? ?? [])
        .map((e) => LibraryItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(),
  );
}
