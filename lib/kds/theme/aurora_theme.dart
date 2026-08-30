import 'package:flutter/material.dart';

import 'dark_theme.dart';
import 'light_theme.dart';

/// Single entry point for the Aurora Design System's `ThemeData`.
///
/// `app/theme/theme_manager.dart` (ETS-01) consumes this instead of
/// building its own placeholder `ColorScheme.fromSeed` themes — this is
/// the "future KDS milestone" that file's doc comments referred to.
abstract final class AuroraTheme {
  static ThemeData get light => kdsLightTheme;
  static ThemeData get dark => kdsDarkTheme;
}
