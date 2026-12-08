import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jplayer/resources/resources.dart';
import 'package:jplayer/src/core/youtube/youtube_playlist.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/local_music_provider.dart';
import 'package:jplayer/src/domain/providers/playback_provider.dart';
import 'package:jplayer/src/domain/providers/youtube_provider.dart';
import 'package:jplayer/src/presentation/themes/themes.dart';
import 'package:jplayer/src/providers/guest_mode_provider.dart';
import 'package:jplayer/generated/l10n.dart';

class YouTubePlaylistsPage extends StatelessWidget {
  const YouTubePlaylistsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.current.youTubeAudioPlaylists),
      ),
      body: const YouTubePlaylistsView(),
    );
  }
}

class YouTubePlaylistsView extends ConsumerStatefulWidget {
  const YouTubePlaylistsView({this.showGuestHeader = false, super.key});

  final bool showGuestHeader;

  @override
  ConsumerState<YouTubePlaylistsView> createState() =>
      _YouTubePlaylistsViewState();
}

class _YouTubePlaylistsViewState extends ConsumerState<YouTubePlaylistsView> {
  static const _samplePlaylistUrl =
      'https://www.youtube.com/playlist?list=PLmWqS9zbqyuYENwIlMjXbyR2-mkJg7ScT';

  final _urlController = TextEditingController();
  bool _loading = false;
  String? _error;
  String? _expandedPlaylistId;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _addPlaylist([String? overrideUrl]) async {
    final url = (overrideUrl ?? _urlController.text).trim();
    if (url.isEmpty) {
      setState(() => _error = 'Please enter a YouTube URL');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final playlist = await ref
          .read(youtubePlaylistsProvider.notifier)
          .addFromUrl(url);
      if (!mounted) return;
      _urlController.clear();
      setState(() {
        _expandedPlaylistId = playlist.id;
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Added "${playlist.title}" (${playlist.tracks.length} tracks)',
          ),
        ),
      );
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Failed to load YouTube playlist: $error';
      });
    }
  }

  Future<void> _playPlaylist(
    YouTubePlaylist playlist, {
    LibraryItem? startSong,
    bool shuffle = false,
  }) async {
    if (playlist.tracks.isEmpty) return;
    final allTracks = List<LibraryItem>.from(playlist.tracks);
    if (shuffle) allTracks.shuffle();
    final first = startSong ?? allTracks.first;
    final startIdx = allTracks.indexWhere((t) => t.id == first.id);
    final window = startIdx <= 0
        ? allTracks.take(25).toList()
        : allTracks.skip(startIdx).take(25).toList();
    await ref
        .read(playbackProvider.notifier)
        .play(first, window, playlist.toPlaylistLibraryItem());
  }

  Future<void> _refresh(YouTubePlaylist playlist) async {
    setState(() => _loading = true);
    try {
      await ref
          .read(youtubePlaylistsProvider.notifier)
          .refreshPlaylist(playlist.id);
    } on Object catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Refresh failed: $error')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final playlists = ref.watch(youtubePlaylistsProvider);
    final isGuest = ref.watch(guestModeProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
        children: [
          if (widget.showGuestHeader) ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.current.youTubeAudioMode,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontFamily: FontFamily.gilroy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(S.current.playYouTubeAudioSubtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isGuest)
                  OutlinedButton.icon(
                    onPressed: () async {
                      await ref
                          .read(guestModeProvider.notifier)
                          .setEnabled(false);
                      if (context.mounted) context.go('/login');
                    },
                    icon: const Icon(Icons.dns_outlined, size: 18),
                    label: Text(S.current.connectServer),
                  ),
              ],
            ),
            const SizedBox(height: 16),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(S.current.addYouTubePlaylistOrVideoUrl,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _urlController,
                          enabled: !_loading,
                          decoration: const InputDecoration(
                            hintText:
                                'https://www.youtube.com/playlist?list=...',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onSubmitted: (_) => unawaited(_addPlaylist()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: _loading ? null : () => _addPlaylist(),
                        icon: _loading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.add),
                        label: Text(S.current.add),
                      ),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: theme.colorScheme.error,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.playlist_play, size: 18),
                        label: Text(S.current.loadSamplePlaylist),
                        onPressed: _loading
                            ? null
                            : () {
                                _urlController.text = _samplePlaylistUrl;
                                unawaited(_addPlaylist(_samplePlaylistUrl));
                              },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (playlists.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.music_note_outlined,
                      size: 48,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                    const SizedBox(height: 12),
                    Text(S.current.noYouTubePlaylistsYet,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(S.current.pasteYouTubeUrlHint,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final playlist in playlists)
              _PlaylistCard(
                playlist: playlist,
                expanded: _expandedPlaylistId == playlist.id,
                onToggleExpand: () {
                  setState(() {
                    _expandedPlaylistId = _expandedPlaylistId == playlist.id
                        ? null
                        : playlist.id;
                  });
                },
                onPlayAll: () => unawaited(_playPlaylist(playlist)),
                onShuffle: () =>
                    unawaited(_playPlaylist(playlist, shuffle: true)),
                onRefresh: () => unawaited(_refresh(playlist)),
                onDelete: () => unawaited(
                  ref
                      .read(youtubePlaylistsProvider.notifier)
                      .removePlaylist(playlist.id),
                ),
                onTrackTap: (track) =>
                    unawaited(_playPlaylist(playlist, startSong: track)),
              ),
          const SizedBox(height: 16),
          _LocalMusicSection(
            tracks: ref.watch(localMusicProvider),
            onPickFiles: () => unawaited(
              ref.read(localMusicProvider.notifier).pickAndAddFiles(),
            ),
            onPickFolder: () => unawaited(
              ref.read(localMusicProvider.notifier).pickAndAddFolder(),
            ),
            onPlayAll: (tracks) => unawaited(_playLocalTracks(tracks)),
            onShuffle: (tracks) =>
                unawaited(_playLocalTracks(tracks, shuffle: true)),
            onTrackTap: (tracks, track) =>
                unawaited(_playLocalTracks(tracks, startSong: track)),
            onRemoveTrack: (id) =>
                unawaited(ref.read(localMusicProvider.notifier).removeTrack(id)),
            onClearAll: () =>
                unawaited(ref.read(localMusicProvider.notifier).clearAll()),
          ),
        ],
      ),
    );
  }

  Future<void> _playLocalTracks(
    List<LibraryItem> source, {
    LibraryItem? startSong,
    bool shuffle = false,
  }) async {
    if (source.isEmpty) return;
    final tracks = List<LibraryItem>.from(source);
    if (shuffle) tracks.shuffle();
    final first = startSong ?? tracks.first;
    await ref
        .read(playbackProvider.notifier)
        .play(first, tracks, LocalMusicNotifier.localPlaylistItem());
  }
}

class _PlaylistCard extends StatelessWidget {
  const _PlaylistCard({
    required this.playlist,
    required this.expanded,
    required this.onToggleExpand,
    required this.onPlayAll,
    required this.onShuffle,
    required this.onRefresh,
    required this.onDelete,
    required this.onTrackTap,
  });

  final YouTubePlaylist playlist;
  final bool expanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onPlayAll;
  final VoidCallback onShuffle;
  final VoidCallback onRefresh;
  final VoidCallback onDelete;
  final ValueChanged<LibraryItem> onTrackTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          ListTile(
            onTap: onToggleExpand,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: playlist.thumbnailUrl != null
                  ? CachedNetworkImage(
                      imageUrl: playlist.thumbnailUrl!,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 56,
                      height: 56,
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.queue_music),
                    ),
            ),
            title: Text(
              playlist.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text('${playlist.author} • ${playlist.tracks.length} ${S.current.songs}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: S.current.playAll,
                  icon: const Icon(Icons.play_arrow_rounded),
                  onPressed: onPlayAll,
                ),
                IconButton(
                  tooltip: S.current.shuffle,
                  icon: const Icon(Icons.shuffle_rounded),
                  onPressed: onShuffle,
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'refresh') onRefresh();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'refresh', child: Text(S.current.refresh)),
                    PopupMenuItem(value: 'delete', child: Text(S.current.delete)),
                  ],
                ),
              ],
            ),
          ),
          if (expanded) ...[
            const Divider(height: 1),
            for (final track in playlist.tracks)
              ListTile(
                dense: true,
                leading: Text(
                  '${track.indexNumber}',
                  style: theme.textTheme.bodySmall,
                ),
                title: Text(
                  track.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  track.artistLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(_formatDuration(track.duration)),
                onTap: () => onTrackTap(track),
              ),
          ],
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    if (d <= Duration.zero) return '';
    final minutes = d.inMinutes;
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class _LocalMusicSection extends StatelessWidget {
  const _LocalMusicSection({
    required this.tracks,
    required this.onPickFiles,
    required this.onPickFolder,
    required this.onPlayAll,
    required this.onShuffle,
    required this.onTrackTap,
    required this.onRemoveTrack,
    required this.onClearAll,
  });

  final List<LibraryItem> tracks;
  final VoidCallback onPickFiles;
  final VoidCallback onPickFolder;
  final ValueChanged<List<LibraryItem>> onPlayAll;
  final ValueChanged<List<LibraryItem>> onShuffle;
  final void Function(List<LibraryItem> tracks, LibraryItem track) onTrackTap;
  final ValueChanged<String> onRemoveTrack;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.library_music_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${S.current.localMusic} (${tracks.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (tracks.isNotEmpty) ...[
                  IconButton(
                    tooltip: S.current.playAll,
                    icon: const Icon(Icons.play_arrow_rounded),
                    onPressed: () => onPlayAll(tracks),
                  ),
                  IconButton(
                    tooltip: S.current.shuffle,
                    icon: const Icon(Icons.shuffle_rounded),
                    onPressed: () => onShuffle(tracks),
                  ),
                  IconButton(
                    tooltip: S.current.clearAll,
                    icon: const Icon(Icons.delete_sweep_outlined),
                    onPressed: onClearAll,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: onPickFiles,
                  icon: const Icon(Icons.audio_file_outlined, size: 18),
                  label: Text(S.current.addLocalFiles),
                ),
                OutlinedButton.icon(
                  onPressed: onPickFolder,
                  icon: const Icon(Icons.create_new_folder_outlined, size: 18),
                  label: Text(S.current.addLocalFolder),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (tracks.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.current.noLocalFilesYet,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      S.current.localMusicHint,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.65,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              const Divider(height: 1),
              for (var i = 0; i < tracks.length; i++)
                ListTile(
                  dense: true,
                  leading: Text('${i + 1}', style: theme.textTheme.bodySmall),
                  title: Text(
                    tracks[i].name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    tracks[i].albumName ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    tooltip: S.current.delete,
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => onRemoveTrack(tracks[i].id),
                  ),
                  onTap: () => onTrackTap(tracks, tracks[i]),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
