import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import '../buttons/aurora_ghost_button.dart';

/// Standard title (+ optional subtitle, + optional trailing action)
/// header used above list/grid sections throughout the app.
class AuroraSectionHeader extends StatelessWidget {
  const AuroraSectionHeader({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: KdsTypography.title.copyWith(color: colorScheme.onSurface)),
              if (subtitle != null) ...[
                const SizedBox(height: KdsSpacing.xs),
                Text(
                  subtitle!,
                  style: KdsTypography.bodySmall.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.7)),
                ),
              ],
            ],
          ),
        ),
        if (actionLabel != null)
          AuroraGhostButton(label: actionLabel!, onPressed: onAction),
      ],
    );
  }
}
