// Based on flutter_sfs by Praween Kumar (Apache License 2.0).
// Changed by Lara Sophie Kreisz, see CHANGELOG.md.

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The calculation behind `.s`, `.w`, `.h` and `.r`. Only used inside the
/// package.
class SFS {
  static const double _fontSizeMin = 5;
  static const double _fontSizeMax = 50;

  // The widths between which a text grows from the smallest to the largest size.
  static const double _screenWidthMin = 320;
  static const double _screenWidthMax = 1920;

  static MediaQueryData? _mediaQueryData;
  static late Size _displaySize;
  static late Size _mobileSize;
  static late bool _orientationAware;

  static void init({
    required MediaQueryData mediaQueryData,
    required Size displaySize,
    required Size mobileSize,
    required bool orientationAware,
  }) {
    _mediaQueryData = mediaQueryData;
    _displaySize = displaySize;
    _mobileSize = mobileSize;
    _orientationAware = orientationAware;
  }

  static MediaQueryData get _data =>
      _mediaQueryData ??
      (throw StateError('Wrap your app in SfsInitBuilder first.'));

  static double w(num v) => v * (_scalingWidth / _mobileSize.width);

  static double h(num v) => v * (_scalingWidth / _mobileSize.height);

  static double font(num s) {
    final growth = (_fontSizeMax - _fontSizeMin) *
        (_scalingWidth - _mobileSize.width) /
        (_screenWidthMax - _screenWidthMin);
    return (s.clamp(_fontSizeMin, _fontSizeMax) + growth)
        .clamp(_fontSizeMin, _fontSizeMax)
        .toDouble();
  }

  /// The width used for scaling.
  static double get _scalingWidth {
    final size = _data.size;

    if (_isSplitScreen) {
      final isLandscape =
          _orientationAware && _data.orientation == Orientation.landscape;
      return math.min(size.width, isLandscape ? size.height : size.height / 2);
    }

    // Never wider than half the window height, but at least the width of a
    // normal phone (mobileSize). Keeps foldables close to phone size, lets
    // tablets grow, and works without knowing the device (iOS doesn't report
    // a fold).
    return math.min(size.width, math.max(_mobileSize.width, size.height / 2));
  }

  static bool get _isSplitScreen {
    const tolerance = 100.0; // ignore minor diffs (status bar, rounding)
    final size = _data.size;
    // Compare short side with short side and long side with long side:
    // iOS always reports the display in portrait, even when held sideways.
    return (_displaySize.shortestSide - size.shortestSide).abs() > tolerance ||
        (_displaySize.longestSide - size.longestSide).abs() > tolerance;
  }
}
