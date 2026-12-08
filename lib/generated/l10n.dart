// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current => _current ?? S();

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;
      return instance;
    });
  }

  static S of(BuildContext context) => S.maybeOf(context) ?? S.current;

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  String get add => Intl.message(
    'Add',
    name: 'add',
    desc: '',
  );
  String get addYouTubePlaylistOrVideoUrl => Intl.message(
    'Add YouTube Playlist or Video URL',
    name: 'addYouTubePlaylistOrVideoUrl',
    desc: '',
  );
  String get addToPlaylist => Intl.message(
    'Add to playlist',
    name: 'addToPlaylist',
    desc: '',
  );
  String get addToQueue => Intl.message(
    'Add to queue',
    name: 'addToQueue',
    desc: '',
  );
  String get airPlayAndBluetooth => Intl.message(
    'AirPlay & Bluetooth',
    name: 'airPlayAndBluetooth',
    desc: '',
  );
  String get albums => Intl.message(
    'Albums',
    name: 'albums',
    desc: '',
  );
  String get allowMultiLibrarySelection => Intl.message(
    'Allow multi-library selection',
    name: 'allowMultiLibrarySelection',
    desc: '',
  );
  String get alwaysShowControls => Intl.message(
    'Always show controls',
    name: 'alwaysShowControls',
    desc: '',
  );
  String get animatedAlbumCovers => Intl.message(
    'Animated album covers',
    name: 'animatedAlbumCovers',
    desc: '',
  );
  String get animationSpeed => Intl.message(
    'Animation speed',
    name: 'animationSpeed',
    desc: '',
  );
  String get appFont => Intl.message(
    'App font',
    name: 'appFont',
    desc: '',
  );
  String get appearsOn => Intl.message(
    'Appears on',
    name: 'appearsOn',
    desc: '',
  );
  String get artist => Intl.message(
    'Artist',
    name: 'artist',
    desc: '',
  );
  String get artists => Intl.message(
    'Artists',
    name: 'artists',
    desc: '',
  );
  String get artworkRedownloadNotice => Intl.message(
    'Artwork will be downloaded again from your server as you browse.',
    name: 'artworkRedownloadNotice',
    desc: '',
  );
  String get atMost => Intl.message(
    'At most',
    name: 'atMost',
    desc: '',
  );
  String get back => Intl.message(
    'Back',
    name: 'back',
    desc: '',
  );
  String get background => Intl.message(
    'Background',
    name: 'background',
    desc: '',
  );
  String get blurOfOtherLines => Intl.message(
    'Blur of other lines',
    name: 'blurOfOtherLines',
    desc: '',
  );
  String get browse => Intl.message(
    'Browse',
    name: 'browse',
    desc: '',
  );
  String get cacheAhead => Intl.message(
    'Cache ahead',
    name: 'cacheAhead',
    desc: '',
  );
  String get cacheEmptied => Intl.message(
    'Cache emptied',
    name: 'cacheEmptied',
    desc: '',
  );
  String get cacheLimit => Intl.message(
    'Cache limit',
    name: 'cacheLimit',
    desc: '',
  );
  String get cachedTrack => Intl.message(
    'Cached track',
    name: 'cachedTrack',
    desc: '',
  );
  String get cancel => Intl.message(
    'Cancel',
    name: 'cancel',
    desc: '',
  );
  String get change => Intl.message(
    'Change',
    name: 'change',
    desc: '',
  );
  String get changeHomeAddress => Intl.message(
    'Change home address',
    name: 'changeHomeAddress',
    desc: '',
  );
  String get changeRemoteAddress => Intl.message(
    'Change remote address',
    name: 'changeRemoteAddress',
    desc: '',
  );
  String get changelog => Intl.message(
    'Changelog',
    name: 'changelog',
    desc: '',
  );
  String get choose => Intl.message(
    'Choose',
    name: 'choose',
    desc: '',
  );
  String get chooseALibrary => Intl.message(
    'Choose a library',
    name: 'chooseALibrary',
    desc: '',
  );
  String get clearImageCache => Intl.message(
    'Clear image cache',
    name: 'clearImageCache',
    desc: '',
  );
  String get clearQueue => Intl.message(
    'Clear queue',
    name: 'clearQueue',
    desc: '',
  );
  String get clearImageCacheConfirm => Intl.message(
    'Clear the image cache?',
    name: 'clearImageCacheConfirm',
    desc: '',
  );
  String get close => Intl.message(
    'Close',
    name: 'close',
    desc: '',
  );
  String get closeLyrics => Intl.message(
    'Close lyrics',
    name: 'closeLyrics',
    desc: '',
  );
  String get closePlayer => Intl.message(
    'Close player',
    name: 'closePlayer',
    desc: '',
  );
  String get code => Intl.message(
    'Code',
    name: 'code',
    desc: '',
  );
  String get colorSchemeLabel => Intl.message(
    'Color scheme:',
    name: 'colorSchemeLabel',
    desc: '',
  );
  String get colourCardsFromCoverArt => Intl.message(
    'Colour cards from cover art',
    name: 'colourCardsFromCoverArt',
    desc: '',
  );
  String get confirm => Intl.message(
    'Confirm',
    name: 'confirm',
    desc: '',
  );
  String get connect => Intl.message(
    'Connect',
    name: 'connect',
    desc: '',
  );
  String get connectLastFm => Intl.message(
    'Connect Last.fm',
    name: 'connectLastFm',
    desc: '',
  );
  String get connectLidarr => Intl.message(
    'Connect Lidarr',
    name: 'connectLidarr',
    desc: '',
  );
  String get connectListenBrainz => Intl.message(
    'Connect ListenBrainz',
    name: 'connectListenBrainz',
    desc: '',
  );
  String get connectServer => Intl.message(
    'Connect Server',
    name: 'connectServer',
    desc: '',
  );
  String get connectToJellyboxLink => Intl.message(
    'Connect to Jellybox Link',
    name: 'connectToJellyboxLink',
    desc: '',
  );
  String get connectToPlayOtherDevices => Intl.message(
    'Connect to play on your other devices',
    name: 'connectToPlayOtherDevices',
    desc: '',
  );
  String get connectLidarrFirst => Intl.message(
    'Connect your Lidarr server first.',
    name: 'connectLidarrFirst',
    desc: '',
  );
  String get connectedToJellyboxLink => Intl.message(
    'Connected to Jellybox Link',
    name: 'connectedToJellyboxLink',
    desc: '',
  );
  String get contentUpdateInterval => Intl.message(
    'Content update interval',
    name: 'contentUpdateInterval',
    desc: '',
  );
  String get continueWithoutServer => Intl.message(
    'Continue without server (YouTube only)',
    name: 'continueWithoutServer',
    desc: '',
  );
  String get continuityNotAvailable => Intl.message(
    'Continuity not available',
    name: 'continuityNotAvailable',
    desc: '',
  );
  String get cornerRounding => Intl.message(
    'Corner rounding',
    name: 'cornerRounding',
    desc: '',
  );
  String get couldNotLoadAlbums => Intl.message(
    'Could not load albums',
    name: 'couldNotLoadAlbums',
    desc: '',
  );
  String get couldNotLoadAlbumsPeriod => Intl.message(
    'Could not load albums.',
    name: 'couldNotLoadAlbumsPeriod',
    desc: '',
  );
  String get couldNotLoadThisAlbum => Intl.message(
    'Could not load this album.',
    name: 'couldNotLoadThisAlbum',
    desc: '',
  );
  String get couldNotLoadThisSection => Intl.message(
    'Could not load this section',
    name: 'couldNotLoadThisSection',
    desc: '',
  );
  String get couldNotLoadThisSectionPeriod => Intl.message(
    'Could not load this section.',
    name: 'couldNotLoadThisSectionPeriod',
    desc: '',
  );
  String get createGitHubIssue => Intl.message(
    'Create a GitHub issue',
    name: 'createGitHubIssue',
    desc: '',
  );
  String get defaultBrowseTab => Intl.message(
    'Default browse tab',
    name: 'defaultBrowseTab',
    desc: '',
  );
  String get defaultStartPage => Intl.message(
    'Default start page',
    name: 'defaultStartPage',
    desc: '',
  );
  String get delete => Intl.message(
    'Delete',
    name: 'delete',
    desc: '',
  );
  String get deletePlaylist => Intl.message(
    'Delete playlist',
    name: 'deletePlaylist',
    desc: '',
  );
  String get deleteSmartPlaylist => Intl.message(
    'Delete smart playlist',
    name: 'deleteSmartPlaylist',
    desc: '',
  );
  String get dev => Intl.message(
    'Dev',
    name: 'dev',
    desc: '',
  );
  String get deviceListSent => Intl.message(
    'Device list sent. Thank you!',
    name: 'deviceListSent',
    desc: '',
  );
  String get deviceName => Intl.message(
    'Device name',
    name: 'deviceName',
    desc: '',
  );
  String get disableAutoGeneratedPlaylists => Intl.message(
    'Disable auto-generated playlists',
    name: 'disableAutoGeneratedPlaylists',
    desc: '',
  );
  String get disconnect => Intl.message(
    'Disconnect',
    name: 'disconnect',
    desc: '',
  );
  String get dismiss => Intl.message(
    'Dismiss',
    name: 'dismiss',
    desc: '',
  );
  String get donate => Intl.message(
    'Donate',
    name: 'donate',
    desc: '',
  );
  String get done => Intl.message(
    'Done',
    name: 'done',
    desc: '',
  );
  String get download => Intl.message(
    'Download',
    name: 'download',
    desc: '',
  );
  String get downloadQuality => Intl.message(
    'Download quality',
    name: 'downloadQuality',
    desc: '',
  );
  String get downloads => Intl.message(
    'Downloads',
    name: 'downloads',
    desc: '',
  );
  String get edit => Intl.message(
    'Edit',
    name: 'edit',
    desc: '',
  );
  String get editCover => Intl.message(
    'Edit cover',
    name: 'editCover',
    desc: '',
  );
  String get editRules => Intl.message(
    'Edit rules',
    name: 'editRules',
    desc: '',
  );
  String get email => Intl.message(
    'Email',
    name: 'email',
    desc: '',
  );
  String get emailMe => Intl.message(
    'Email me',
    name: 'emailMe',
    desc: '',
  );
  String get emptyCache => Intl.message(
    'Empty cache',
    name: 'emptyCache',
    desc: '',
  );
  String get emptyCacheConfirm => Intl.message(
    'Empty the cache?',
    name: 'emptyCacheConfirm',
    desc: '',
  );
  String get enableAnimatedCoverArt => Intl.message(
    'Enable animated cover art',
    name: 'enableAnimatedCoverArt',
    desc: '',
  );
  String get enableHaloEffect => Intl.message(
    'Enable halo effect for currently playing media',
    name: 'enableHaloEffect',
    desc: '',
  );
  String get enablePins => Intl.message(
    'Enable pins',
    name: 'enablePins',
    desc: '',
  );
  String get enterServerAddress => Intl.message(
    'Enter a server address',
    name: 'enterServerAddress',
    desc: '',
  );
  String get exitStudioMode => Intl.message(
    'Exit studio mode',
    name: 'exitStudioMode',
    desc: '',
  );
  String get favourites => Intl.message(
    'Favourites',
    name: 'favourites',
    desc: '',
  );
  String get findMissingLyricsLrclib => Intl.message(
    'Find missing lyrics on LRCLIB',
    name: 'findMissingLyricsLrclib',
    desc: '',
  );
  String get finishHighlightedRules => Intl.message(
    'Finish the highlighted rules to see a preview.',
    name: 'finishHighlightedRules',
    desc: '',
  );
  String get flowTuning => Intl.message(
    'Flow tuning',
    name: 'flowTuning',
    desc: '',
  );
  String get forgetMixesDebug => Intl.message(
    'Forget mixes, restart to re-sync (debug)',
    name: 'forgetMixesDebug',
    desc: '',
  );
  String get forgotPassword => Intl.message(
    'Forgot password?',
    name: 'forgotPassword',
    desc: '',
  );
  String get frequentlyPlayed => Intl.message(
    'Frequently played',
    name: 'frequentlyPlayed',
    desc: '',
  );
  String get getKeysOnFanart => Intl.message(
    'Get keys on fanart.tv',
    name: 'getKeysOnFanart',
    desc: '',
  );
  String get getTokenFromListenBrainz => Intl.message(
    'Get your token from listenbrainz.org',
    name: 'getTokenFromListenBrainz',
    desc: '',
  );
  String get genres => Intl.message(
    'Genres',
    name: 'genres',
    desc: '',
  );
  String get goToAlbum => Intl.message(
    'Go to album',
    name: 'goToAlbum',
    desc: '',
  );
  String get goToArtist => Intl.message(
    'Go to artist',
    name: 'goToArtist',
    desc: '',
  );
  String get gotIt => Intl.message(
    'Got it',
    name: 'gotIt',
    desc: '',
  );
  String get group => Intl.message(
    'Group',
    name: 'group',
    desc: '',
  );
  String get groupVolume => Intl.message(
    'Group volume',
    name: 'groupVolume',
    desc: '',
  );
  String get hideContinuityFromCast => Intl.message(
    'Hide continuity from cast selector',
    name: 'hideContinuityFromCast',
    desc: '',
  );
  String get hideFavourites => Intl.message(
    'Hide favourites',
    name: 'hideFavourites',
    desc: '',
  );
  String get hideRecentReleases => Intl.message(
    'Hide recent releases',
    name: 'hideRecentReleases',
    desc: '',
  );
  String get hideRecentlyPlayed => Intl.message(
    'Hide recently played',
    name: 'hideRecentlyPlayed',
    desc: '',
  );
  String get hideSongRatings => Intl.message(
    'Hide song ratings',
    name: 'hideSongRatings',
    desc: '',
  );
  String get home => Intl.message(
    'Home',
    name: 'home',
    desc: '',
  );
  String get homePageRefreshed => Intl.message(
    'Home page refreshed',
    name: 'homePageRefreshed',
    desc: '',
  );
  String get imageCacheCleared => Intl.message(
    'Image cache cleared',
    name: 'imageCacheCleared',
    desc: '',
  );
  String get infinitePlayback => Intl.message(
    'Infinite playback',
    name: 'infinitePlayback',
    desc: '',
  );
  String get instantMix => Intl.message(
    'Instant mix',
    name: 'instantMix',
    desc: '',
  );
  String get isPublic => Intl.message(
    'Is public',
    name: 'isPublic',
    desc: '',
  );
  String get jellyBoxWillReconnect => Intl.message(
    'JellyBox will reconnect when your server is reachable.',
    name: 'jellyBoxWillReconnect',
    desc: '',
  );
  String get jellyboxLinkNotConnected => Intl.message(
    'Jellybox Link not connected',
    name: 'jellyboxLinkNotConnected',
    desc: '',
  );
  String get joinDiscord => Intl.message(
    'Join Discord',
    name: 'joinDiscord',
    desc: '',
  );
  String get jumpBackIn => Intl.message(
    'Jump back in',
    name: 'jumpBackIn',
    desc: '',
  );
  String get keepDownload => Intl.message(
    'Keep download',
    name: 'keepDownload',
    desc: '',
  );
  String get keepScreenOn => Intl.message(
    'Keep the screen on',
    name: 'keepScreenOn',
    desc: '',
  );
  String get letLidarrSearch => Intl.message(
    'Let Lidarr search for new additions',
    name: 'letLidarrSearch',
    desc: '',
  );
  String get library => Intl.message(
    'Library',
    name: 'library',
    desc: '',
  );
  String get lidarrMonitorArtist => Intl.message(
    'Lidarr will also monitor artist for new releases',
    name: 'lidarrMonitorArtist',
    desc: '',
  );
  String get like => Intl.message(
    'Like',
    name: 'like',
    desc: '',
  );
  String get liked => Intl.message(
    'Liked',
    name: 'liked',
    desc: '',
  );
  String get linkATv => Intl.message(
    'Link a TV',
    name: 'linkATv',
    desc: '',
  );
  String get loadSamplePlaylist => Intl.message(
    'Load Sample Playlist',
    name: 'loadSamplePlaylist',
    desc: '',
  );
  String get loadMore => Intl.message(
    'Load more…',
    name: 'loadMore',
    desc: '',
  );
  String get loading => Intl.message(
    'Loading…',
    name: 'loading',
    desc: '',
  );
  String get logOut => Intl.message(
    'Log out',
    name: 'logOut',
    desc: '',
  );
  String get logOutOfThisServer => Intl.message(
    'Log out of this server',
    name: 'logOutOfThisServer',
    desc: '',
  );
  String get login => Intl.message(
    'Login',
    name: 'login',
    desc: '',
  );
  String get logout => Intl.message(
    'Logout',
    name: 'logout',
    desc: '',
  );
  String get lookingUpMusicBrainz => Intl.message(
    'Looking up on MusicBrainz',
    name: 'lookingUpMusicBrainz',
    desc: '',
  );
  String get lyricsTextAlignment => Intl.message(
    'Lyrics text alignment',
    name: 'lyricsTextAlignment',
    desc: '',
  );
  String get lyricsTextSize => Intl.message(
    'Lyrics text size',
    name: 'lyricsTextSize',
    desc: '',
  );
  String get madeForYou => Intl.message(
    'Made for you',
    name: 'madeForYou',
    desc: '',
  );
  String get makePanelsSemiTransparent => Intl.message(
    'Make panels semi-transparent',
    name: 'makePanelsSemiTransparent',
    desc: '',
  );
  String get fullScreenStudioMode => Intl.message(
    'Make player full screen when Studio Mode enabled',
    name: 'fullScreenStudioMode',
    desc: '',
  );
  String get match => Intl.message(
    'Match',
    name: 'match',
    desc: '',
  );
  String get matchButtonColours => Intl.message(
    'Match button colours to the current track',
    name: 'matchButtonColours',
    desc: '',
  );
  String get metadataProfile => Intl.message(
    'Metadata profile',
    name: 'metadataProfile',
    desc: '',
  );
  String get monitorArtist => Intl.message(
    'Monitor artist',
    name: 'monitorArtist',
    desc: '',
  );
  String get more => Intl.message(
    'More',
    name: 'more',
    desc: '',
  );
  String get mostPlayedLast30Days => Intl.message(
    'Most played in the last 30 days',
    name: 'mostPlayedLast30Days',
    desc: '',
  );
  String get name => Intl.message(
    'Name',
    name: 'name',
    desc: '',
  );
  String get deviceNameHelper => Intl.message(
    'Name of this device in the continuity device picker.',
    name: 'deviceNameHelper',
    desc: '',
  );
  String get newPlaylist => Intl.message(
    'New playlist',
    name: 'newPlaylist',
    desc: '',
  );
  String get newSmartPlaylist => Intl.message(
    'New smart playlist',
    name: 'newSmartPlaylist',
    desc: '',
  );
  String get newestRelease => Intl.message(
    'Newest release',
    name: 'newestRelease',
    desc: '',
  );
  String get no => Intl.message(
    'No',
    name: 'no',
    desc: '',
  );
  String get noYouTubePlaylistsYet => Intl.message(
    'No YouTube playlists added yet',
    name: 'noYouTubePlaylistsYet',
    desc: '',
  );
  String get noAlbums => Intl.message(
    'No albums',
    name: 'noAlbums',
    desc: '',
  );
  String get noDownloadsYet => Intl.message(
    'No downloads yet',
    name: 'noDownloadsYet',
    desc: '',
  );
  String get noLibrariesFound => Intl.message(
    'No libraries found :(',
    name: 'noLibrariesFound',
    desc: '',
  );
  String get noMusicLibrariesFound => Intl.message(
    'No music libraries found on this server',
    name: 'noMusicLibrariesFound',
    desc: '',
  );
  String get noOtherLinkDevices => Intl.message(
    'No other devices are signed in to Jellybox Link.',
    name: 'noOtherLinkDevices',
    desc: '',
  );
  String get noResumePoints => Intl.message(
    'No resume points',
    name: 'noResumePoints',
    desc: '',
  );
  String get noSongsInAlbum => Intl.message(
    'No songs in this album',
    name: 'noSongsInAlbum',
    desc: '',
  );
  String get noSongsMatch => Intl.message(
    'No songs match.',
    name: 'noSongsMatch',
    desc: '',
  );
  String get notAvailableOffline => Intl.message(
    'Not available offline',
    name: 'notAvailableOffline',
    desc: '',
  );
  String get notInYourLibrary => Intl.message(
    'Not in your library',
    name: 'notInYourLibrary',
    desc: '',
  );
  String get notNow => Intl.message(
    'Not now',
    name: 'notNow',
    desc: '',
  );
  String get nothingFound => Intl.message(
    'Nothing found.',
    name: 'nothingFound',
    desc: '',
  );
  String get nothingInQueue => Intl.message(
    'Nothing in queue',
    name: 'nothingInQueue',
    desc: '',
  );
  String get nothingIsPlaying => Intl.message(
    'Nothing is playing',
    name: 'nothingIsPlaying',
    desc: '',
  );
  String get nothingPlayedLast30Days => Intl.message(
    'Nothing played in the last 30 days.',
    name: 'nothingPlayedLast30Days',
    desc: '',
  );
  String get nowPlaying => Intl.message(
    'Now playing',
    name: 'nowPlaying',
    desc: '',
  );
  String get offlineOnlyDownloads => Intl.message(
    'Offline — only downloads are available',
    name: 'offlineOnlyDownloads',
    desc: '',
  );
  String get open => Intl.message(
    'Open',
    name: 'open',
    desc: '',
  );
  String get openDownloads => Intl.message(
    'Open downloads',
    name: 'openDownloads',
    desc: '',
  );
  String get optOutAnalytics => Intl.message(
    'Opt out of analytics and crash reports',
    name: 'optOutAnalytics',
    desc: '',
  );
  String get paletteGenerator => Intl.message(
    'Palette generator:',
    name: 'paletteGenerator',
    desc: '',
  );
  String get paletteSettings => Intl.message(
    'Palette settings',
    name: 'paletteSettings',
    desc: '',
  );
  String get password => Intl.message(
    'Password',
    name: 'password',
    desc: '',
  );
  String get pasteYouTubeUrlHint => Intl.message(
    'Paste a YouTube playlist URL above to stream audio only.',
    name: 'pasteYouTubeUrlHint',
    desc: '',
  );
  String get pasteListenBrainzToken => Intl.message(
    'Paste the user token from your ListenBrainz settings.',
    name: 'pasteListenBrainzToken',
    desc: '',
  );
  String get personalKey => Intl.message(
    'Personal key',
    name: 'personalKey',
    desc: '',
  );
  String get pickYourColors => Intl.message(
    'Pick your colors',
    name: 'pickYourColors',
    desc: '',
  );
  String get pinned => Intl.message(
    'Pinned',
    name: 'pinned',
    desc: '',
  );
  String get pins => Intl.message(
    'Pins',
    name: 'pins',
    desc: '',
  );
  String get pinsLongevity => Intl.message(
    'Pins longevity',
    name: 'pinsLongevity',
    desc: '',
  );
  String get play => Intl.message(
    'Play',
    name: 'play',
    desc: '',
  );
  String get playYouTubeAudioSubtitle => Intl.message(
    'Play YouTube music video playlists as audio only',
    name: 'playYouTubeAudioSubtitle',
    desc: '',
  );
  String get playAll => Intl.message(
    'Play all',
    name: 'playAll',
    desc: '',
  );
  String get playDisc => Intl.message(
    'Play disc',
    name: 'playDisc',
    desc: '',
  );
  String get playNext => Intl.message(
    'Play next',
    name: 'playNext',
    desc: '',
  );
  String get playOn => Intl.message(
    'Play on',
    name: 'playOn',
    desc: '',
  );
  String get playShuffle => Intl.message(
    'Play shuffle',
    name: 'playShuffle',
    desc: '',
  );
  String get player => Intl.message(
    'Player',
    name: 'player',
    desc: '',
  );
  String get playlistName => Intl.message(
    'Playlist name',
    name: 'playlistName',
    desc: '',
  );
  String get playlists => Intl.message(
    'Playlists',
    name: 'playlists',
    desc: '',
  );
  String get popular => Intl.message(
    'Popular',
    name: 'popular',
    desc: '',
  );
  String get preview => Intl.message(
    'Preview',
    name: 'preview',
    desc: '',
  );
  String get projectApiKey => Intl.message(
    'Project API key',
    name: 'projectApiKey',
    desc: '',
  );
  String get purgeCache => Intl.message(
    'Purge cache',
    name: 'purgeCache',
    desc: '',
  );
  String get qualityProfile => Intl.message(
    'Quality profile',
    name: 'qualityProfile',
    desc: '',
  );
  String get queue => Intl.message(
    'Queue',
    name: 'queue',
    desc: '',
  );
  String get queueCache => Intl.message(
    'Queue cache',
    name: 'queueCache',
    desc: '',
  );
  String get quickConnect => Intl.message(
    'Quick Connect',
    name: 'quickConnect',
    desc: '',
  );
  String get readingLidarrSettings => Intl.message(
    'Reading Lidarr settings…',
    name: 'readingLidarrSettings',
    desc: '',
  );
  String get rebuildMixesDebug => Intl.message(
    'Rebuild mixes (debug)',
    name: 'rebuildMixesDebug',
    desc: '',
  );
  String get recentReleases => Intl.message(
    'Recent releases',
    name: 'recentReleases',
    desc: '',
  );
  String get recentlyAdded => Intl.message(
    'Recently added',
    name: 'recentlyAdded',
    desc: '',
  );
  String get recentlyPlayed => Intl.message(
    'Recently played',
    name: 'recentlyPlayed',
    desc: '',
  );
  String get refresh => Intl.message(
    'Refresh',
    name: 'refresh',
    desc: '',
  );
  String get refreshNow => Intl.message(
    'Refresh now',
    name: 'refreshNow',
    desc: '',
  );
  String get rememberLyricsMode => Intl.message(
    'Remember lyrics mode',
    name: 'rememberLyricsMode',
    desc: '',
  );
  String get remote => Intl.message(
    'Remote',
    name: 'remote',
    desc: '',
  );
  String get removeDownload => Intl.message(
    'Remove download',
    name: 'removeDownload',
    desc: '',
  );
  String get removeFromPlaylist => Intl.message(
    'Remove from playlist',
    name: 'removeFromPlaylist',
    desc: '',
  );
  String get removeFromQueue => Intl.message(
    'Remove from queue',
    name: 'removeFromQueue',
    desc: '',
  );
  String get removeGroup => Intl.message(
    'Remove group',
    name: 'removeGroup',
    desc: '',
  );
  String get removeKeys => Intl.message(
    'Remove keys',
    name: 'removeKeys',
    desc: '',
  );
  String get removeMix => Intl.message(
    'Remove mix',
    name: 'removeMix',
    desc: '',
  );
  String get removeRemoteAddress => Intl.message(
    'Remove remote address',
    name: 'removeRemoteAddress',
    desc: '',
  );
  String get removeRule => Intl.message(
    'Remove rule',
    name: 'removeRule',
    desc: '',
  );
  String get renameThisDevice => Intl.message(
    'Rename this device',
    name: 'renameThisDevice',
    desc: '',
  );
  String get repeat => Intl.message(
    'Repeat',
    name: 'repeat',
    desc: '',
  );
  String get repeatAll => Intl.message(
    'Repeat all',
    name: 'repeatAll',
    desc: '',
  );
  String get repeatOne => Intl.message(
    'Repeat one',
    name: 'repeatOne',
    desc: '',
  );
  String get reportBugOrFeature => Intl.message(
    'Report a bug or request a feature',
    name: 'reportBugOrFeature',
    desc: '',
  );
  String get reset => Intl.message(
    'Reset',
    name: 'reset',
    desc: '',
  );
  String get resume => Intl.message(
    'Resume',
    name: 'resume',
    desc: '',
  );
  String get retry => Intl.message(
    'Retry',
    name: 'retry',
    desc: '',
  );
  String get rootFolder => Intl.message(
    'Root folder',
    name: 'rootFolder',
    desc: '',
  );
  String get rule => Intl.message(
    'Rule',
    name: 'rule',
    desc: '',
  );
  String get save => Intl.message(
    'Save',
    name: 'save',
    desc: '',
  );
  String get saveAsPlaylist => Intl.message(
    'Save as playlist',
    name: 'saveAsPlaylist',
    desc: '',
  );
  String get saveLyricsState => Intl.message(
    'Save lyrics state',
    name: 'saveLyricsState',
    desc: '',
  );
  String get savedQueues => Intl.message(
    'Saved queues',
    name: 'savedQueues',
    desc: '',
  );
  String get savedQueuesDebug => Intl.message(
    'Saved queues (debug)',
    name: 'savedQueuesDebug',
    desc: '',
  );
  String get scanAgain => Intl.message(
    'Scan again',
    name: 'scanAgain',
    desc: '',
  );
  String get search => Intl.message(
    'Search',
    name: 'search',
    desc: '',
  );
  String get searchAgain => Intl.message(
    'Search again',
    name: 'searchAgain',
    desc: '',
  );
  String get selectLibrary => Intl.message(
    'Select Library',
    name: 'selectLibrary',
    desc: '',
  );
  String get selectAPlaylist => Intl.message(
    'Select a playlist',
    name: 'selectAPlaylist',
    desc: '',
  );
  String get server => Intl.message(
    'Server',
    name: 'server',
    desc: '',
  );
  String get serverUrl => Intl.message(
    'Server URL',
    name: 'serverUrl',
    desc: '',
  );
  String get serverAddress => Intl.message(
    'Server address',
    name: 'serverAddress',
    desc: '',
  );
  String get setupRelayPlugin => Intl.message(
    'Set up the JellyBox Relay plugin',
    name: 'setupRelayPlugin',
    desc: '',
  );
  String get settings => Intl.message(
    'Settings',
    name: 'settings',
    desc: '',
  );
  String get shadow => Intl.message(
    'Shadow',
    name: 'shadow',
    desc: '',
  );
  String get share => Intl.message(
    'Share',
    name: 'share',
    desc: '',
  );
  String get shareDeviceList => Intl.message(
    'Share this device list with the developer',
    name: 'shareDeviceList',
    desc: '',
  );
  String get shareOnDiscord => Intl.message(
    'Share what I am listening to on Discord',
    name: 'shareOnDiscord',
    desc: '',
  );
  String get shareWhatFound => Intl.message(
    'Share what JellyBox found?',
    name: 'shareWhatFound',
    desc: '',
  );
  String get sharedSecret => Intl.message(
    'Shared secret',
    name: 'sharedSecret',
    desc: '',
  );
  String get showAzIndex => Intl.message(
    'Show A–Z index on browse lists sorted by name',
    name: 'showAzIndex',
    desc: '',
  );
  String get showAlbumCoversDiscord => Intl.message(
    'Show album covers on Discord',
    name: 'showAlbumCoversDiscord',
    desc: '',
  );
  String get showCoverOverVideo => Intl.message(
    'Show cover art over video background',
    name: 'showCoverOverVideo',
    desc: '',
  );
  String get showFanartBackgrounds => Intl.message(
    'Show fanart.tv backgrounds on artist pages',
    name: 'showFanartBackgrounds',
    desc: '',
  );
  String get showLyrics => Intl.message(
    'Show lyrics',
    name: 'showLyrics',
    desc: '',
  );
  String get showMiniPlayer => Intl.message(
    'Show mini player',
    name: 'showMiniPlayer',
    desc: '',
  );
  String get showOfflineModeToggle => Intl.message(
    'Show offline mode toggle',
    name: 'showOfflineModeToggle',
    desc: '',
  );
  String get showRecentlyPlayedRow => Intl.message(
    'Show recently played row',
    name: 'showRecentlyPlayedRow',
    desc: '',
  );
  String get shuffle => Intl.message(
    'Shuffle',
    name: 'shuffle',
    desc: '',
  );
  String get shufflePlay => Intl.message(
    'Shuffle play',
    name: 'shufflePlay',
    desc: '',
  );
  String get sidebarAndPlayer => Intl.message(
    'Sidebar and player',
    name: 'sidebarAndPlayer',
    desc: '',
  );
  String get signIn => Intl.message(
    'Sign in',
    name: 'signIn',
    desc: '',
  );
  String get signInAgain => Intl.message(
    'Sign in again',
    name: 'signInAgain',
    desc: '',
  );
  String get signInOnYourPhone => Intl.message(
    'Sign in on your phone',
    name: 'signInOnYourPhone',
    desc: '',
  );
  String get signInToMusicServer => Intl.message(
    'Sign in to your music server',
    name: 'signInToMusicServer',
    desc: '',
  );
  String get signOut => Intl.message(
    'Sign out',
    name: 'signOut',
    desc: '',
  );
  String get sleepTimer => Intl.message(
    'Sleep timer',
    name: 'sleepTimer',
    desc: '',
  );
  String get smartPlaylists => Intl.message(
    'Smart playlists',
    name: 'smartPlaylists',
    desc: '',
  );
  String get songs => Intl.message(
    'Songs',
    name: 'songs',
    desc: '',
  );
  String get sort => Intl.message(
    'Sort',
    name: 'sort',
    desc: '',
  );
  String get sortBy => Intl.message(
    'Sort by',
    name: 'sortBy',
    desc: '',
  );
  String get stopDownload => Intl.message(
    'Stop download',
    name: 'stopDownload',
    desc: '',
  );
  String get streamingQualityCellular => Intl.message(
    'Streaming quality on cellular',
    name: 'streamingQualityCellular',
    desc: '',
  );
  String get studioMode => Intl.message(
    'Studio mode',
    name: 'studioMode',
    desc: '',
  );
  String get removedFromPlaylist => Intl.message(
    'Successfully removed item from playlist',
    name: 'removedFromPlaylist',
    desc: '',
  );
  String get support => Intl.message(
    'Support',
    name: 'support',
    desc: '',
  );
  String get switchServer => Intl.message(
    'Switch server',
    name: 'switchServer',
    desc: '',
  );
  String get syncEverythingAgain => Intl.message(
    'Sync everything again',
    name: 'syncEverythingAgain',
    desc: '',
  );
  String get syncingEverythingNotice => Intl.message(
    'Syncing everything again. This can take a minute.',
    name: 'syncingEverythingNotice',
    desc: '',
  );
  String get tapToConnect => Intl.message(
    'Tap to connect',
    name: 'tapToConnect',
    desc: '',
  );
  String get lidarrApiKeyHelp => Intl.message(
    'The API key is under Settings > General in Lidarr.',
    name: 'lidarrApiKeyHelp',
    desc: '',
  );
  String get quickConnectCodeDuration => Intl.message(
    'The code works for 10 minutes.',
    name: 'quickConnectCodeDuration',
    desc: '',
  );
  String get noLogYet => Intl.message(
    'There is no log yet',
    name: 'noLogYet',
    desc: '',
  );
  String get thisTv => Intl.message(
    'This TV',
    name: 'thisTv',
    desc: '',
  );
  String get actionNeedsConnection => Intl.message(
    'This action needs a connection',
    name: 'actionNeedsConnection',
    desc: '',
  );
  String get thisDevice => Intl.message(
    'This device',
    name: 'thisDevice',
    desc: '',
  );
  String get mixNoLongerAvailable => Intl.message(
    'This mix is no longer available',
    name: 'mixNoLongerAvailable',
    desc: '',
  );
  String get tintAlbumPages => Intl.message(
    'Tint album pages with cover art colours',
    name: 'tintAlbumPages',
    desc: '',
  );
  String get title => Intl.message(
    'Title',
    name: 'title',
    desc: '',
  );
  String get cachedTracksDeleteWarning => Intl.message(
    'Tracks cached ahead for offline playback will be deleted.',
    name: 'cachedTracksDeleteWarning',
    desc: '',
  );
  String get trust => Intl.message(
    'Trust',
    name: 'trust',
    desc: '',
  );
  String get tryAgain => Intl.message(
    'Try again',
    name: 'tryAgain',
    desc: '',
  );
  String get turnOff => Intl.message(
    'Turn off',
    name: 'turnOff',
    desc: '',
  );
  String get somethingWentWrong => Intl.message(
    'Uff! Something went wrong...',
    name: 'somethingWentWrong',
    desc: '',
  );
  String get unpinFromHome => Intl.message(
    'Unpin from home',
    name: 'unpinFromHome',
    desc: '',
  );
  String get unpinFromSidebar => Intl.message(
    'Unpin from sidebar',
    name: 'unpinFromSidebar',
    desc: '',
  );
  String get untrustedCertificate => Intl.message(
    'Untrusted certificate',
    name: 'untrustedCertificate',
    desc: '',
  );
  String get updateDownloadsOnCellular => Intl.message(
    'Update downloaded playlists on cellular',
    name: 'updateDownloadsOnCellular',
    desc: '',
  );
  String get useOriginal => Intl.message(
    'Use original',
    name: 'useOriginal',
    desc: '',
  );
  String get useVideoCovers => Intl.message(
    'Use video covers when available',
    name: 'useVideoCovers',
    desc: '',
  );
  String get useOwnFanartKeys => Intl.message(
    'Use your own fanart.tv keys',
    name: 'useOwnFanartKeys',
    desc: '',
  );
  String get userToken => Intl.message(
    'User token',
    name: 'userToken',
    desc: '',
  );
  String get viewOn => Intl.message(
    'View on',
    name: 'viewOn',
    desc: '',
  );
  String get viewOnMusicBrainz => Intl.message(
    'View on MusicBrainz',
    name: 'viewOnMusicBrainz',
    desc: '',
  );
  String get volumeNormalization => Intl.message(
    'Volume normalization',
    name: 'volumeNormalization',
    desc: '',
  );
  String get waitingForApproval => Intl.message(
    'Waiting for approval',
    name: 'waitingForApproval',
    desc: '',
  );
  String get whatLinkSees => Intl.message(
    'What Link sees',
    name: 'whatLinkSees',
    desc: '',
  );
  String get yes => Intl.message(
    'Yes',
    name: 'yes',
    desc: '',
  );
  String get youMayAlsoLike => Intl.message(
    'You may also like',
    name: 'youMayAlsoLike',
    desc: '',
  );
  String get youTubeAudioMode => Intl.message(
    'YouTube Audio Mode',
    name: 'youTubeAudioMode',
    desc: '',
  );
  String get youTubeAudioPlaylists => Intl.message(
    'YouTube Audio Playlists',
    name: 'youTubeAudioPlaylists',
    desc: '',
  );
  String get expandSidebar => Intl.message(
    'Expand sidebar',
    name: 'expandSidebar',
    desc: '',
  );
  String get collapseSidebar => Intl.message(
    'Collapse sidebar',
    name: 'collapseSidebar',
    desc: '',
  );
  String get youtube => Intl.message(
    'YouTube',
    name: 'youtube',
    desc: '',
  );
  String get language => Intl.message(
    'Language',
    name: 'language',
    desc: '',
  );
  String get korean => Intl.message(
    'Korean',
    name: 'korean',
    desc: '',
  );
  String get english => Intl.message(
    'English',
    name: 'english',
    desc: '',
  );
  String get carSignInArtist => Intl.message(
    'Open JellyBox to connect to your server or add YouTube URL',
    name: 'carSignInArtist',
    desc: '',
  );
  String get downloadsStillAvailable => Intl.message(
    'Downloads are still available',
    name: 'downloadsStillAvailable',
    desc: '',
  );
  String get carOfflineTitle => Intl.message(
    'JellyBox can\'t connect to your server',
    name: 'carOfflineTitle',
    desc: '',
  );
  String get pleaseEnterYouTubeUrl => Intl.message(
    'Please enter a YouTube URL',
    name: 'pleaseEnterYouTubeUrl',
    desc: '',
  );
  String get localMusic => Intl.message(
    'Local Music',
    name: 'localMusic',
    desc: '',
  );
  String get addLocalFiles => Intl.message(
    'Add MP3 / Audio Files',
    name: 'addLocalFiles',
    desc: '',
  );
  String get addLocalFolder => Intl.message(
    'Add Folder',
    name: 'addLocalFolder',
    desc: '',
  );
  String get clearAll => Intl.message(
    'Clear all',
    name: 'clearAll',
    desc: '',
  );
  String get noLocalFilesYet => Intl.message(
    'No local audio files added yet',
    name: 'noLocalFilesYet',
    desc: '',
  );
  String get localMusicHint => Intl.message(
    'Add MP3, FLAC, M4A, or OGG files from your device or PC.',
    name: 'localMusicHint',
    desc: '',
  );
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ko'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
