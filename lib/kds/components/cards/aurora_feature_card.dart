import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import 'aurora_card.dart';

/// Larger card for a browsable feature/activity tile — e.g. "Coloring
/// Pages" or "Learn to Draw" on the Studio Dashboard (MDS-001 §5).
class AuroraFeatureCard extends StatelessWidget {
  const AuroraFeatureCard({
    required this.icon,
    required this.title,
    this.description,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? description;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: colorScheme.secondary.withValues(alpha: 0.14),
              borderRadius: KdsRadius.mdRadius,
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: colorScheme.secondary, size: 22),
          ),
          const SizedBox(height: KdsSpacing.sm),
          Text(title, style: KdsTypography.titleSmall.copyWith(color: colorScheme.onSurface)),
          if (description != null) ...[
            const SizedBox(height: KdsSpacing.xs),
            Text(
              description!,
              style: KdsTypography.bodySmall.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
          ],
        ],
      ),
    );
  }
}
