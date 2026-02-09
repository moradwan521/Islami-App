// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/Hadeth_black.svg
  SvgGenImage get hadethBlack =>
      const SvgGenImage('assets/icons/Hadeth_black.svg');

  /// File path: assets/icons/Hadeth_white.svg
  SvgGenImage get hadethWhite =>
      const SvgGenImage('assets/icons/Hadeth_white.svg');

  /// File path: assets/icons/Quran_black.svg
  SvgGenImage get quranBlack =>
      const SvgGenImage('assets/icons/Quran_black.svg');

  /// File path: assets/icons/Quran_white.svg
  SvgGenImage get quranWhite =>
      const SvgGenImage('assets/icons/Quran_white.svg');

  /// File path: assets/icons/Radio_black.svg
  SvgGenImage get radioBlack =>
      const SvgGenImage('assets/icons/Radio_black.svg');

  /// File path: assets/icons/Radio_white.svg
  SvgGenImage get radioWhite =>
      const SvgGenImage('assets/icons/Radio_white.svg');

  /// File path: assets/icons/Sebha_black.svg
  SvgGenImage get sebhaBlack =>
      const SvgGenImage('assets/icons/Sebha_black.svg');

  /// File path: assets/icons/Sebha_white.svg
  SvgGenImage get sebhaWhite =>
      const SvgGenImage('assets/icons/Sebha_white.svg');

  /// File path: assets/icons/Time_black.svg
  SvgGenImage get timeBlack => const SvgGenImage('assets/icons/Time_black.svg');

  /// File path: assets/icons/Time_white.svg
  SvgGenImage get timeWhite => const SvgGenImage('assets/icons/Time_white.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    hadethBlack,
    hadethWhite,
    quranBlack,
    quranWhite,
    radioBlack,
    radioWhite,
    sebhaBlack,
    sebhaWhite,
    timeBlack,
    timeWhite,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Splash_Screen.png
  AssetGenImage get splashScreen =>
      const AssetGenImage('assets/images/Splash_Screen.png');

  /// File path: assets/images/hadeth_background.png
  AssetGenImage get hadethBackground =>
      const AssetGenImage('assets/images/hadeth_background.png');

  AssetGenImage get mosqueradio =>
      const AssetGenImage('assets/images/mosque_radio.png');

  AssetGenImage get soundwave =>
      const AssetGenImage('assets/images/sound_wave.png');

  AssetGenImage get sebha => const AssetGenImage('assets/images/sebha.png');

  /// File path: assets/images/img_header.png
  AssetGenImage get imgHeader =>
      const AssetGenImage('assets/images/img_header.png');

  /// File path: assets/images/quran_background.png
  AssetGenImage get quranBackground =>
      const AssetGenImage('assets/images/quran_background.png');

  /// File path: assets/images/radio_background.png
  AssetGenImage get radioBackground =>
      const AssetGenImage('assets/images/radio_background.png');

  /// File path: assets/images/sebha_background.png
  AssetGenImage get sebhaBackground =>
      const AssetGenImage('assets/images/sebha_background.png');

  /// File path: assets/images/time_background.png
  AssetGenImage get timeBackground =>
      const AssetGenImage('assets/images/time_background.png');

  AssetGenImage get onboarding1 =>
      const AssetGenImage('assets/images/onboarding_1.png');

  AssetGenImage get onboarding2 =>
      const AssetGenImage('assets/images/onboarding_2.png');

  AssetGenImage get onboarding3 =>
      const AssetGenImage('assets/images/onboarding_3.png');

  AssetGenImage get onboarding4 =>
      const AssetGenImage('assets/images/onboarding_4.png');

  AssetGenImage get onboarding5 =>
      const AssetGenImage('assets/images/onboarding_5.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    splashScreen,
    hadethBackground,
    imgHeader,
    quranBackground,
    radioBackground,
    sebhaBackground,
    timeBackground,
    mosqueradio,
    soundwave,
    sebha,
    onboarding1,
    onboarding2,
    onboarding3,
    onboarding4,
    onboarding5,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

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

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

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
    _svg.ColorMapper? colorMapper,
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
        colorMapper: colorMapper,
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
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
