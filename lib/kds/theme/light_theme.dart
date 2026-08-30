import 'package:flutter/material.dart';

import '../design_tokens/colors.dart';
import '../design_tokens/elevation.dart';
import '../design_tokens/radius.dart';
import '../design_tokens/typography.dart';

/// Light `ThemeData`, built exclusively from KDS design tokens.
///
/// No color, font size, radius, or elevation literal appears in this
/// file that isn't sourced from `kds/design_tokens/` (ETS-02 contract:
/// "ThemeData must consume ONLY design tokens").
final ThemeData kdsLightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: KdsLightColors.background,
  colorScheme: const ColorScheme.light(
    primary: KdsLightColors.primary,
    secondary: KdsLightColors.secondary,
    surface: KdsLightColors.surface,
    surfaceContainerHighest: KdsLightColors.surfaceVariant,
    error: KdsLightColors.error,
    onPrimary: KdsLightColors.textInverse,
    onSecondary: KdsLightColors.textInverse,
    onSurface: KdsLightColors.textPrimary,
    onError: KdsLightColors.textInverse,
    outline: KdsLightColors.outline,
  ),
  dividerColor: KdsLightColors.divider,
  cardColor: KdsLightColors.card,
  cardTheme: CardThemeData(
    color: KdsLightColors.card,
    elevation: KdsElevation.level2,
    shape: RoundedRectangleBorder(borderRadius: KdsRadius.lgRadius),
  ),
  textTheme: const TextTheme(
    displayLarge: KdsTypography.displayLarge,
    displayMedium: KdsTypography.display,
    headlineMedium: KdsTypography.headline,
    titleLarge: KdsTypography.title,
    titleMedium: KdsTypography.titleSmall,
    bodyLarge: KdsTypography.body,
    bodyMedium: KdsTypography.bodySmall,
    labelLarge: KdsTypography.label,
    bodySmall: KdsTypography.caption,
  ).apply(
    bodyColor: KdsLightColors.textPrimary,
    displayColor: KdsLightColors.textPrimary,
  ),
);
