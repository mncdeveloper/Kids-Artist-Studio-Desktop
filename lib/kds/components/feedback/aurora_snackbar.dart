import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Severity variants for [AuroraSnackBar].
enum AuroraSnackBarVariant { info, success, error }

/// Standard Aurora snackbar — call [AuroraSnackBar.show] instead of
/// building `SnackBar` inline, so styling stays consistent app-wide.
abstract final class AuroraSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    AuroraSnackBarVariant variant = AuroraSnackBarVariant.info,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    final Color bg;
    switch (variant) {
      case AuroraSnackBarVariant.success:
        bg = colorScheme.primary;
      case AuroraSnackBarVariant.error:
        bg = colorScheme.error;
      case AuroraSnackBarVariant.info:
        bg = colorScheme.inverseSurface;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: KdsTypography.bodySmall.copyWith(color: colorScheme.onPrimary)),
        backgroundColor: bg,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: KdsRadius.mdRadius),
        margin: const EdgeInsets.all(KdsSpacing.md),
      ),
    );
  }
}
