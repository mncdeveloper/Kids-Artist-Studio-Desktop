import 'package:flutter/painting.dart';

/// Raw Aurora 2026 brand palette — private. 
/// 
/// Defined in UX-1B spec. Nothing outside this file should reference 
/// these hex values directly; always go through semantic tokens instead.
abstract final class _AuroraPalette {
  // Brand Colors
  static const Color electricViolet = Color(0xFF6C5CE7);
  static const Color radiantTeal = Color(0xFF2FD9C4);
  static const Color coralGlow = Color(0xFFFF7A6B);
  
  // Neutral / Paper scale
  static const Color softPaper = Color(0xFFFDFDFF);
  static const Color paper100 = Color(0xFFF1EFFB);
  
  // Ink scale
  static const Color ink900 = Color(0xFF16151F);
  static const Color ink700 = Color(0xFF2E2C3D);
  static const Color ink500 = Color(0xFF5B5870);
  static const Color ink300 = Color(0xFF9C99AE);
  static const Color ink100 = Color(0xFFE7E5F0);

  // Status
  static const Color success = Color(0xFF33C481);
  static const Color warning = Color(0xFFFFAA33);
  static const Color error = Color(0xFFEF5A5A);
}

/// Semantic color tokens for the Light theme (Premium 2026).
abstract final class KdsLightColors {
  static const Color primary = _AuroraPalette.electricViolet;
  static const Color primaryContainer = Color(0x1A6C5CE7); // 10% opacity
  
  static const Color secondary = _AuroraPalette.radiantTeal;
  static const Color secondaryContainer = Color(0x1A2FD9C4);
  
  static const Color accent = _AuroraPalette.coralGlow;

  static const Color background = _AuroraPalette.softPaper;
  static const Color canvas = _AuroraPalette.softPaper;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = _AuroraPalette.paper100;
  static const Color card = Color(0xFFFFFFFF);
  
  // Glass tokens (Premium 2026)
  static const Color glassSurface = Color(0xA6FFFFFF); // 65% White
  static const Color glassBorder = Color(0x33FFFFFF);  // 20% White

  static const Color textPrimary = _AuroraPalette.ink900;
  static const Color textSecondary = _AuroraPalette.ink500;
  static const Color textMuted = _AuroraPalette.ink300;
  static const Color textInverse = Color(0xFFFFFFFF);

  static const Color divider = _AuroraPalette.ink100;
  static const Color outline = _AuroraPalette.ink300;

  static const Color success = _AuroraPalette.success;
  static const Color warning = _AuroraPalette.warning;
  static const Color error = _AuroraPalette.error;
  static const Color info = _AuroraPalette.radiantTeal;
  
  static const Color disabled = _AuroraPalette.ink100;
}

/// Semantic color tokens for the Dark theme.
///
/// Preserved for architecture safety, though Light is flagship.
abstract final class KdsDarkColors {
  static const Color primary = _AuroraPalette.electricViolet;
  static const Color primaryContainer = Color(0x336C5CE7);
  
  static const Color secondary = _AuroraPalette.radiantTeal;
  static const Color secondaryContainer = Color(0x332FD9C4);
  
  static const Color accent = _AuroraPalette.coralGlow;

  static const Color background = _AuroraPalette.ink900;
  static const Color surface = _AuroraPalette.ink700;
  static const Color surfaceVariant = _AuroraPalette.ink500;
  static const Color card = _AuroraPalette.ink700;
  
  static const Color glassSurface = Color(0xCC2E2C3D); // 80% Ink700
  static const Color glassBorder = Color(0x33FFFFFF);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = _AuroraPalette.ink100;
  static const Color textMuted = _AuroraPalette.ink300;
  static const Color textInverse = _AuroraPalette.ink900;

  static const Color divider = _AuroraPalette.ink500;
  static const Color outline = _AuroraPalette.ink300;

  static const Color success = _AuroraPalette.success;
  static const Color warning = _AuroraPalette.warning;
  static const Color error = _AuroraPalette.error;
  static const Color info = _AuroraPalette.radiantTeal;
  
  static const Color disabled = _AuroraPalette.ink700;
}
