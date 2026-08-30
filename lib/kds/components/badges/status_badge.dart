import 'package:flutter/material.dart';

import '../../design_tokens/colors.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Semantic status values for [StatusBadge].
enum AuroraStatus { success, warning, error, info }

/// Small status pill (e.g. "Completed", "In Progress") using the
/// semantic success/warning/error/info color tokens.
///
/// `ColorScheme` has no dedicated success/warning/info slots, so this
/// widget reads directly from [KdsLightColors]/[KdsDarkColors] based on
/// the current brightness — still tokens-only, just not routed through
/// `Theme.of(context).colorScheme` since Material's ColorScheme doesn't
/// model these semantics.
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.label, required this.status, super.key});

  final String label;
  final AuroraStatus status;

  Color _colorFor(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    switch (status) {
      case AuroraStatus.success:
        return isDark ? KdsDarkColors.success : KdsLightColors.success;
      case AuroraStatus.warning:
        return isDark ? KdsDarkColors.warning : KdsLightColors.warning;
      case AuroraStatus.error:
        return isDark ? KdsDarkColors.error : KdsLightColors.error;
      case AuroraStatus.info:
        return isDark ? KdsDarkColors.info : KdsLightColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(Theme.of(context).brightness);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: KdsRadius.pillRadius,
      ),
      child: Text(label, style: KdsTypography.caption.copyWith(color: color)),
    );
  }
}
