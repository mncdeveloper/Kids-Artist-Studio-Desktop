import 'package:flutter/painting.dart';

/// Corner radius scale, in logical pixels (dp).
///
/// Feature and widget code must use these tokens for all `BorderRadius` —
/// no hardcoded radius values (MDS-002 §14).
abstract final class KdsRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  // --- Semantic Aliases (UX-1B) ------------------------------------------
  
  /// Small controls (size chips, micro buttons).
  static const double controlSmall = sm;
  
  /// Standard buttons and card internal elements.
  static const double controlMedium = md;
  
  /// Primary cards and floating toolbars.
  static const double card = lg;
  
  /// Large contextual panels and drawer-like surfaces.
  static const double panel = xl;
  
  /// Main dialog surfaces.
  static const double dialog = xxl;

  /// Stadium-shaped radius for pill buttons/chips.
  static const double pill = 999;

  /// Fully round radius for square widgets (swatches, icons).
  static const double circle = 999;

  // --- Convenience Getters -----------------------------------------------

  static BorderRadius get xsRadius => BorderRadius.circular(xs);
  static BorderRadius get smRadius => BorderRadius.circular(sm);
  static BorderRadius get mdRadius => BorderRadius.circular(md);
  static BorderRadius get lgRadius => BorderRadius.circular(lg);
  static BorderRadius get xlRadius => BorderRadius.circular(xl);
  static BorderRadius get xxlRadius => BorderRadius.circular(xxl);
  static BorderRadius get pillRadius => BorderRadius.circular(pill);
  static BorderRadius get circleRadius => BorderRadius.circular(circle);
}
