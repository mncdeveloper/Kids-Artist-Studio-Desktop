import 'package:flutter/painting.dart';

/// Reusable 2026 soft/ambient shadow presets.
///
/// Feature and widget code must use these tokens — no inline
/// `BoxShadow` definitions (MDS-002 §15).
abstract final class KdsShadows {
  /// Subtle shadow for base cards.
  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x0A000000), // 4% opacity
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  /// Standard shadow for elevated controls.
  static const List<BoxShadow> standard = [
    BoxShadow(
      color: Color(0x14000000), // 8% opacity
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  /// Floating shadow for primary toolbars and navigation.
  static const List<BoxShadow> floating = [
    BoxShadow(
      color: Color(0x1F000000), // 12% opacity
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  /// Specialized shadow for glass surfaces with a slight violet tint.
  static const List<BoxShadow> glassAmbient = [
    BoxShadow(
      color: Color(0x1A6C5CE7), // 10% Electric Violet
      blurRadius: 32,
      offset: Offset(0, 12),
    ),
  ];
  
  // Backward compatibility with V1 tokens
  static const List<BoxShadow> soft = subtle;
  static const List<BoxShadow> medium = standard;
  static const List<BoxShadow> strong = floating;
}
