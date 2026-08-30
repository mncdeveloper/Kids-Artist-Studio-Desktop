import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Semantic variants for [AuroraBadge] (UX-1B).
enum AuroraBadgeVariant { success, info, warning, error, neutral }

/// Premium status badge for communication (e.g. "Saved", "Unsaved").
/// 
/// Provides high-quality feedback with semantic coloring and subtle 
/// transparency effects.
class AuroraBadge extends StatelessWidget {
  const AuroraBadge({
    required this.label,
    this.variant = AuroraBadgeVariant.neutral,
    this.icon,
    this.isSpinning = false,
    super.key,
  });

  final String label;
  final AuroraBadgeVariant variant;
  final IconData? icon;
  final bool isSpinning;

  /// Wraps [child] with a badge positioned at the top-right corner.
  /// 
  /// Preserved for backward compatibility with KDS V1.
  static Widget wrap({
    required Widget child,
    required Widget badge,
    AlignmentGeometry alignment = Alignment.topRight,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: alignment == Alignment.topRight || alignment == Alignment.topLeft ? -6 : null,
          bottom: alignment == Alignment.bottomRight || alignment == Alignment.bottomLeft ? -6 : null,
          right: alignment == Alignment.topRight || alignment == Alignment.bottomRight ? -6 : null,
          left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft ? -6 : null,
          child: badge,
        ),
      ],
    );
  }

  Color _colorFor(ColorScheme colorScheme) {
    switch (variant) {
      case AuroraBadgeVariant.success:
        return Colors.green;
      case AuroraBadgeVariant.info:
        return colorScheme.primary;
      case AuroraBadgeVariant.warning:
        return Colors.orange;
      case AuroraBadgeVariant.error:
        return colorScheme.error;
      case AuroraBadgeVariant.neutral:
        return colorScheme.onSurface.withValues(alpha: 0.6);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = _colorFor(colorScheme);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: KdsSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: KdsRadius.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSpinning)
            SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            )
          else if (icon != null)
            Icon(icon, size: 12, color: color),
          
          if (icon != null || isSpinning) 
            const SizedBox(width: KdsSpacing.xs),
            
          Text(
            label,
            style: KdsTypography.caption.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
