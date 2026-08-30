import 'package:flutter/animation.dart';

/// Animation curve tokens.
///
/// Feature and widget code must use these tokens — no inline `Curves.*`
/// references (MDS-002 §17). Values map onto Flutter's built-in curves;
/// centralizing them here means the mapping can change in one place.
abstract final class KdsCurves {
  static const Curve standard = Curves.easeInOutCubic;
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve fastOutSlowIn = Curves.fastOutSlowIn;
}
