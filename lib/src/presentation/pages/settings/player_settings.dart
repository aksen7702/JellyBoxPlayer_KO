import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/core/enums/enums.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/presentation/pages/settings/settings_controls.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/generated/l10n.dart';

class PlayerSettings extends ConsumerWidget {
  const PlayerSettings({super.key});

  static const Map<KeepScreenOn, String> _keepScreenOnLabels = {
    KeepScreenOn.never: 'Never',
    KeepScreenOn.charging: 'While charging',
    KeepScreenOn.always: 'Always',
  };

  static const Map<VolumeNormalization, String> _normalizationLabels = {
    VolumeNormalization.off: 'Off',
    VolumeNormalization.track: 'Per song',
    VolumeNormalization.album: 'Per album',
  };

  static const Map<AnimationSpeed, String> _animationSpeedLabels = {
    AnimationSpeed.none: 'None',
    AnimationSpeed.slow: 'Slow',
    AnimationSpeed.medium: 'Medium',
    AnimationSpeed.fast: 'Fast',
  };

  static const Map<StudioBackground, String> _studioBackgroundLabels = {
    StudioBackground.aurora: 'Aurora',
    StudioBackground.fluid: 'Fluid',
  };

  static const Map<StudioLyricsPlacement, String> _studioLyricsLabels = {
    StudioLyricsPlacement.right: 'Right side',
    StudioLyricsPlacement.left: 'Left side',
    StudioLyricsPlacement.separate: 'Separate page',
  };

  static const Map<LyricsAlignment, String> _lyricsAlignmentLabels = {
    LyricsAlignment.left: 'Left',
    LyricsAlignment.center: 'Middle',
    LyricsAlignment.right: 'Right',
  };

  static const Map<LyricsBlur, String> _lyricsBlurLabels = {
    LyricsBlur.off: 'Disabled',
    LyricsBlur.medium: 'Medium',
    LyricsBlur.hard: 'Hard',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        const SettingsGroupHeader('Playback'),
        SettingCheckbox(
          setting: AppSetting.infinitePlayback,
          label: S.current.infinitePlayback,
        ),
        const SettingNote(
          'When the queue is about to end, adds songs similar to what '
          'you have been playing. Paused while repeat is on.',
        ),
        SettingsEnumDropdown<VolumeNormalization>(
          label: S.current.volumeNormalization,
          setting: AppSetting.volumeNormalization,
          value: volumeNormalizationProvider,
          options: _normalizationLabels,
        ),
        const SettingNote(
          'Turns loud songs down so everything plays at a similar volume. '
          'Uses the loudness your server measured: Jellyfin 10.9 or newer, '
          'or ReplayGain tags on Navidrome. Per album keeps the volume '
          'differences inside an album. This device only, not when casting.',
        ),
        if (device.isMobile) ...[
          const SettingsGroupHeader('Landscape player'),
          SettingsEnumDropdown<KeepScreenOn>(
            label: S.current.keepScreenOn,
            setting: AppSetting.keepScreenOn,
            value: keepScreenOnProvider,
            options: _keepScreenOnLabels,
          ),
          SettingsEnumDropdown<AnimationSpeed>(
            label: S.current.animationSpeed,
            setting: AppSetting.animationSpeed,
            value: animationSpeedProvider,
            options: _animationSpeedLabels,
          ),
        ] else ...[
          const SettingsGroupHeader('Studio Mode'),
          if (supportsWindowFullscreen)
            SettingCheckbox(
              setting: AppSetting.studioModeFullscreen,
              label: S.current.fullScreenStudioMode,
            ),
          SettingCheckbox(
            setting: AppSetting.studioModeVideoCovers,
            label: S.current.useVideoCovers,
          ),
          SettingCheckbox(
            setting: AppSetting.studioModePinnedControls,
            label: S.current.alwaysShowControls,
          ),
          SettingCheckbox(
            setting: AppSetting.studioModeCoverOverVideo,
            label: S.current.showCoverOverVideo,
          ),
          SettingCheckbox(
            setting: AppSetting.studioModeRememberLyrics,
            label: S.current.rememberLyricsMode,
          ),
          SettingsEnumDropdown<StudioBackground>(
            label: S.current.background,
            setting: AppSetting.studioModeBackground,
            value: studioBackgroundProvider,
            options: _studioBackgroundLabels,
          ),
          SettingsEnumDropdown<StudioLyricsPlacement>(
            label: S.current.showLyrics,
            setting: AppSetting.studioModeLyricsPlacement,
            value: studioLyricsPlacementProvider,
            options: _studioLyricsLabels,
          ),
          SettingsEnumDropdown<AnimationSpeed>(
            label: S.current.animationSpeed,
            setting: AppSetting.animationSpeed,
            value: animationSpeedProvider,
            options: _animationSpeedLabels,
          ),
          if (supportsKeepScreenOn) ...[
            SettingsEnumDropdown<KeepScreenOn>(
              label: S.current.keepScreenOn,
              setting: AppSetting.keepScreenOn,
              value: keepScreenOnProvider,
              options: _keepScreenOnLabels,
            ),
            const SettingNote('Applies while Studio Mode is open.'),
          ],
        ],
        const SettingsGroupHeader('Lyrics'),
        SettingsEnumDropdown<LyricsAlignment>(
          label: S.current.lyricsTextAlignment,
          setting: AppSetting.lyricsAlignment,
          value: lyricsAlignmentProvider,
          options: _lyricsAlignmentLabels,
        ),
        SettingSlider(
          label: S.current.lyricsTextSize,
          setting: AppSetting.lyricsTextSize,
          value: lyricsTextSizeProvider,
          min: lyricsTextSizeMin,
          max: lyricsTextSizeMax,
          step: 10,
          suffix: '%',
        ),
        SettingsEnumDropdown<LyricsBlur>(
          label: S.current.blurOfOtherLines,
          setting: AppSetting.lyricsBlur,
          value: lyricsBlurProvider,
          options: _lyricsBlurLabels,
        ),
        SettingCheckbox(
          setting: AppSetting.lrclibLyrics,
          label: S.current.findMissingLyricsLrclib,
        ),
        const SettingNote(
          'When your server has no lyrics for a song, looks '
          'them up on lrclib.net, a free public lyrics library.',
        ),
      ],
    );
  }
}
