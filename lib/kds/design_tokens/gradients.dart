import 'package:flutter/painting.dart';

/// Reusable Aurora 2026 gradients.
///
/// Feature widgets must use one of these — no custom `LinearGradient`
/// definitions inline (MDS-002 §16).
abstract final class KdsGradients {
  /// Primary action surface gradient (UX-1B).
  static const LinearGradient auroraHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C5CE7), Color(0xFF3AA0FF)],
  );

  /// Soft teal radial glow for background depth.
  static const RadialGradient auroraGlow = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: [
      Color(0x1A2FD9C4), // 10% Radiant Teal
      Color(0x002FD9C4), // Transparent
    ],
  );

  static const LinearGradient auroraSunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF7A6B), Color(0xFFFFC93C)],
  );

  static const LinearGradient auroraOcean = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3AA0FF), Color(0xFF2FD9C4)],
  );

  static const LinearGradient auroraPurple = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4834A6), Color(0xFF6C5CE7)],
  );

  static const LinearGradient auroraAccent = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFF6FB2), Color(0xFFFF7A6B)],
  );

  /// All gradients, keyed by display name — used by the KDS dev preview
  /// page.
  static const Map<String, dynamic> all = {
    'Aurora Hero': auroraHero,
    'Aurora Glow': auroraGlow,
    'Aurora Sunset': auroraSunset,
    'Aurora Ocean': auroraOcean,
    'Aurora Purple': auroraPurple,
    'Aurora Accent': auroraAccent,
  };
}
