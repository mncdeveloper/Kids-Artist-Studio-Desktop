import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Size variants shared across all Aurora buttons.
///
/// Centralized here (rather than duplicated per button widget) so every
/// button family stays visually consistent — see PDS-001 "no duplicated
/// code".
enum AuroraButtonSize { small, medium, large }

/// Shared sizing helpers consumed by every `Aurora*Button` widget.
abstract final class AuroraButtonMetrics {
  static double height(AuroraButtonSize size) {
    switch (size) {
      case AuroraButtonSize.small:
        return 36;
      case AuroraButtonSize.medium:
        return 48;
      case AuroraButtonSize.large:
        return 56;
    }
  }

  static EdgeInsets padding(AuroraButtonSize size) {
    switch (size) {
      case AuroraButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: KdsSpacing.md);
      case AuroraButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: KdsSpacing.lg);
      case AuroraButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: KdsSpacing.xl);
    }
  }

  static TextStyle labelStyle(AuroraButtonSize size) {
    return size == AuroraButtonSize.small
        ? KdsTypography.bodySmall
        : KdsTypography.label;
  }

  static double iconSize(AuroraButtonSize size) {
    return size == AuroraButtonSize.large ? 22 : 18;
  }
}
