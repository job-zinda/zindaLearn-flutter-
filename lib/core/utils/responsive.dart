import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Lightweight responsive scaling helpers.
///
/// - `context.r(16)` scales spacing/padding based on screen size.
/// - `context.sp(14)` scales font sizes (same scaling as `r`).
extension ResponsiveX on BuildContext {
  Size get _screenSize => MediaQuery.sizeOf(this);

  /// A conservative scale factor based on shortest side vs 375 (iPhone-ish base).
  double get _scale {
    final shortest = math.max(1.0, _screenSize.shortestSide);
    final s = shortest / 375.0;
    return s.clamp(0.85, 1.25);
  }

  double r(double value) => value * _scale;

  double sp(double fontSize) => r(fontSize);
}

