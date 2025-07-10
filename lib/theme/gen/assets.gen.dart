/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class Assets {
  const Assets._();

  /// File path: assets/icons/album.svg
  static const SvgGenImage iconsAlbum = SvgGenImage('assets/icons/album.svg');

  /// File path: assets/icons/apple.svg
  static const SvgGenImage iconsApple = SvgGenImage('assets/icons/apple.svg');

  /// File path: assets/icons/artist.svg
  static const SvgGenImage iconsArtist = SvgGenImage('assets/icons/artist.svg');

  /// File path: assets/icons/bell.svg
  static const SvgGenImage iconsBell = SvgGenImage('assets/icons/bell.svg');

  /// File path: assets/icons/checkbox.svg
  static const SvgGenImage iconsCheckbox =
      SvgGenImage('assets/icons/checkbox.svg');

  /// File path: assets/icons/checkbox_selected.svg
  static const SvgGenImage iconsCheckboxSelected =
      SvgGenImage('assets/icons/checkbox_selected.svg');

  /// File path: assets/icons/email.svg
  static const SvgGenImage iconsEmail = SvgGenImage('assets/icons/email.svg');

  /// File path: assets/icons/facebook.svg
  static const SvgGenImage iconsFacebook =
      SvgGenImage('assets/icons/facebook.svg');

  /// File path: assets/icons/google.svg
  static const SvgGenImage iconsGoogle = SvgGenImage('assets/icons/google.svg');

  /// File path: assets/icons/hide.svg
  static const SvgGenImage iconsHide = SvgGenImage('assets/icons/hide.svg');

  /// File path: assets/icons/home.svg
  static const SvgGenImage iconsHome = SvgGenImage('assets/icons/home.svg');

  /// File path: assets/icons/library.svg
  static const SvgGenImage iconsLibrary =
      SvgGenImage('assets/icons/library.svg');

  /// File path: assets/icons/password.svg
  static const SvgGenImage iconsPassword =
      SvgGenImage('assets/icons/password.svg');

  /// File path: assets/icons/playlist.svg
  static const SvgGenImage iconsPlaylist =
      SvgGenImage('assets/icons/playlist.svg');

  /// File path: assets/icons/queue.svg
  static const SvgGenImage iconsQueue = SvgGenImage('assets/icons/queue.svg');

  /// File path: assets/icons/radio_default.svg
  static const SvgGenImage iconsRadioDefault =
      SvgGenImage('assets/icons/radio_default.svg');

  /// File path: assets/icons/radio_selected.svg
  static const SvgGenImage iconsRadioSelected =
      SvgGenImage('assets/icons/radio_selected.svg');

  /// File path: assets/icons/search.svg
  static const SvgGenImage iconsSearch = SvgGenImage('assets/icons/search.svg');

  /// File path: assets/icons/search2.svg
  static const SvgGenImage iconsSearch2 =
      SvgGenImage('assets/icons/search2.svg');

  /// File path: assets/icons/settings.svg
  static const SvgGenImage iconsSettings =
      SvgGenImage('assets/icons/settings.svg');

  /// File path: assets/icons/show.svg
  static const SvgGenImage iconsShow = SvgGenImage('assets/icons/show.svg');

  /// File path: assets/icons/sleep.svg
  static const SvgGenImage iconsSleep = SvgGenImage('assets/icons/sleep.svg');

  /// File path: assets/icons/sort.svg
  static const SvgGenImage iconsSort = SvgGenImage('assets/icons/sort.svg');

  /// File path: assets/icons/stats.svg
  static const SvgGenImage iconsStats = SvgGenImage('assets/icons/stats.svg');

  /// File path: assets/icons/user.svg
  static const SvgGenImage iconsUser = SvgGenImage('assets/icons/user.svg');

  /// File path: assets/images/launcher_icon.png
  static const AssetGenImage imagesLauncherIcon =
      AssetGenImage('assets/images/launcher_icon.png');

  /// File path: assets/images/onboarding_background.png
  static const AssetGenImage imagesOnboardingBackground =
      AssetGenImage('assets/images/onboarding_background.png');

  /// List of all assets
  static List<dynamic> get values => [
        iconsAlbum,
        iconsApple,
        iconsArtist,
        iconsBell,
        iconsCheckbox,
        iconsCheckboxSelected,
        iconsEmail,
        iconsFacebook,
        iconsGoogle,
        iconsHide,
        iconsHome,
        iconsLibrary,
        iconsPassword,
        iconsPlaylist,
        iconsQueue,
        iconsRadioDefault,
        iconsRadioSelected,
        iconsSearch,
        iconsSearch2,
        iconsSettings,
        iconsShow,
        iconsSleep,
        iconsSort,
        iconsStats,
        iconsUser,
        imagesLauncherIcon,
        imagesOnboardingBackground
      ];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class SvgGenImage {
  const SvgGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = false;

  const SvgGenImage.vec(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter: colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
