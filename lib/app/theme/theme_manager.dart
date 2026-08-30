import 'package:flutter/material.dart';

import '../../kds/theme/aurora_theme.dart';

/// Supported theme modes for Kids Artist Studio.
enum AppThemeMode { light, dark }

/// Provides the two theme configurations required by MDS-002 §11.
///
/// As of ETS-02, both themes are sourced from the Aurora Design System
/// ([AuroraTheme]) — the KDS milestone this file's ETS-01 doc comments
/// referred to. No colors, typography, or other visual values are
/// defined in this file; it only resolves which token-built `ThemeData`
/// to hand to `MaterialApp.router`.
abstract final class ThemeManager {
  static ThemeData get lightTheme => AuroraTheme.light;

  static ThemeData get darkTheme => AuroraTheme.dark;

  /// Resolves a [ThemeMode] (Flutter's own enum, used by
  /// `MaterialApp.themeMode`) from our [AppThemeMode].
  static ThemeMode resolveThemeMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
    }
  }
}
