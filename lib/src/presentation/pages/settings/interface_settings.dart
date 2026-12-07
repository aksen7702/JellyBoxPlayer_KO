import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/core/enums/enums.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/presentation/pages/settings/settings_controls.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/src/presentation/widgets/floating_panels.dart';
import 'package:jplayer/src/providers/locale_provider.dart';
import 'package:jplayer/generated/l10n.dart';

class InterfaceSettings extends ConsumerWidget {
  const InterfaceSettings({super.key});

  static Map<ItemList, String> get _browseTabLabels => {
    ItemList.albums: S.current.albums,
    ItemList.artists: S.current.artists,
    ItemList.songs: S.current.songs,
    ItemList.playlists: S.current.playlists,
    ItemList.genres: S.current.genres,
  };

  static Map<StartPage, String> get _startPageLabels => {
    StartPage.home: S.current.home,
    StartPage.browse: S.current.browse,
  };

  static const Map<AnimatedCovers, String> _animatedCoversLabels = {
    AnimatedCovers.always: 'Always',
    AnimatedCovers.wifi: 'On Wi-Fi',
    AnimatedCovers.never: 'Never',
  };

  static const Map<AppFont, String> _fontLabels = {
    AppFont.gilroy: 'Gilroy',
    AppFont.inter: 'Inter',
    AppFont.onest: 'Onest',
    AppFont.montserrat: 'Montserrat',
    AppFont.archivo: 'Archivo',
  };

  static const _dropdownWidth = 180.0;

  static const Map<PanelShadow, String> _panelShadowLabels = {
    PanelShadow.none: 'None',
    PanelShadow.min: 'Minimal',
    PanelShadow.normal: 'Normal',
  };

  static const Map<PanelStyle, String> _panelStyleLabels = {
    PanelStyle.hard: 'Hard edges',
    PanelStyle.floating: 'Floating',
    PanelStyle.infiniteFloating: 'Infinite floating',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        const SettingsGroupHeader('Navigation'),
        SettingsEnumDropdown<StartPage>(
          width: _dropdownWidth,
          label: S.current.defaultStartPage,
          setting: AppSetting.defaultStartPage,
          value: defaultStartPageProvider,
          options: _startPageLabels,
        ),
        SettingsEnumDropdown<ItemList>(
          width: _dropdownWidth,
          label: S.current.defaultBrowseTab,
          setting: AppSetting.defaultBrowseTab,
          value: defaultBrowseTabProvider,
          options: _browseTabLabels,
        ),
        SettingCheckbox(
          setting: AppSetting.letterRuler,
          label: S.current.showAzIndex,
        ),
        const SettingsGroupHeader('Look'),
        SettingDropdown<String>(
          label: S.current.language,
          width: _dropdownWidth,
          value: ref.watch(localeProvider).languageCode,
          options: {
            'ko': S.current.korean,
            'en': S.current.english,
          },
          onChanged: (code) {
            ref.read(localeProvider.notifier).setLocale(Locale(code));
          },
        ),
        const ColorThemePicker(),
        SettingsEnumDropdown<AppFont>(
          width: _dropdownWidth,
          label: S.current.appFont,
          setting: AppSetting.appFont,
          value: appFontProvider,
          options: _fontLabels,
        ),
        if (device.isDesktop)
          SettingsEnumDropdown<PanelStyle>(
            width: _dropdownWidth,
            label: S.current.sidebarAndPlayer,
            setting: AppSetting.panelStyle,
            value: panelStyleProvider,
            options: _panelStyleLabels,
          ),
        if (device.isDesktop &&
            ref.watch(panelStyleProvider).isFloating &&
            FloatingPanels.maxRadius >= 1)
          SettingSlider(
            label: S.current.cornerRounding,
            setting: AppSetting.panelRadius,
            value: panelRadiusProvider,
            min: 0,
            max: FloatingPanels.maxRadius.floorToDouble(),
          ),
        if (device.isDesktop &&
            ref.watch(panelStyleProvider).isFloating &&
            AppColors.from(context).isLight)
          SettingsEnumDropdown<PanelShadow>(
            width: _dropdownWidth,
            label: S.current.shadow,
            setting: AppSetting.panelShadow,
            value: panelShadowProvider,
            options: _panelShadowLabels,
          ),
        if (device.isDesktop &&
            ref.watch(panelStyleProvider) == PanelStyle.infiniteFloating)
          SettingCheckbox(
            setting: AppSetting.panelTranslucent,
            label: S.current.makePanelsSemiTransparent,
          ),
        SettingCheckbox(
          setting: AppSetting.artworkAccent,
          label: S.current.matchButtonColours,
        ),
        SettingCheckbox(
          setting: AppSetting.nowPlayingHalo,
          label: S.current.enableHaloEffect,
        ),
        SettingCheckbox(
          setting: AppSetting.ratingsHidden,
          label: S.current.hideSongRatings,
        ),
        if (device.isMobile) ...[
          SettingCheckbox(
            setting: AppSetting.albumArtTint,
            label: S.current.tintAlbumPages,
          ),
          SettingsEnumDropdown<AnimatedCovers>(
            width: _dropdownWidth,
            label: S.current.animatedAlbumCovers,
            setting: AppSetting.animatedCovers,
            value: animatedCoversProvider,
            options: _animatedCoversLabels,
          ),
        ] else
          SettingCheckbox(
            setting: AppSetting.desktopAnimatedCovers,
            label: S.current.enableAnimatedCoverArt,
          ),
      ],
    );
  }
}
