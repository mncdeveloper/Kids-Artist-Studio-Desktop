import 'package:flutter/material.dart';

import '../../design_tokens/gradients.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/shadows.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Large gradient-filled hero card — used for the Studio Dashboard "Hero"
/// section (MDS-001 §5) and similar high-emphasis promos.
class AuroraHeroCard extends StatelessWidget {
  const AuroraHeroCard({
    required this.title,
    this.subtitle,
    this.gradient = KdsGradients.auroraHero,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String title;
  final String? subtitle;
  final LinearGradient gradient;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: KdsRadius.xlRadius,
      child: InkWell(
        borderRadius: KdsRadius.xlRadius,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(KdsSpacing.lg),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: KdsRadius.xlRadius,
            boxShadow: KdsShadows.medium,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: KdsTypography.headline.copyWith(color: Colors.white),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: KdsSpacing.xs),
                      Text(
                        subtitle!,
                        style: KdsTypography.body.copyWith(color: Colors.white.withValues(alpha: 0.9)),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
