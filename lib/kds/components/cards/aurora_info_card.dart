import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import 'aurora_card.dart';

/// Compact leading-icon + title/subtitle informational card (e.g. a
/// single stat, a tip, an inline notice).
class AuroraInfoCard extends StatelessWidget {
  const AuroraInfoCard({
    required this.icon,
    required this.title,
    this.subtitle,
    this.variant = AuroraCardVariant.filled,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final AuroraCardVariant variant;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraCard(
      variant: variant,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: KdsRadius.mdRadius,
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: colorScheme.primary, size: 20),
          ),
          const SizedBox(width: KdsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: KdsTypography.titleSmall.copyWith(color: colorScheme.onSurface)),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: KdsTypography.bodySmall.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.7)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
