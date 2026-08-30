import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Standard tappable list row with optional leading icon, subtitle, and
/// trailing widget.
class AuroraListTile extends StatelessWidget {
  const AuroraListTile({
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      borderRadius: KdsRadius.mdRadius,
      child: InkWell(
        borderRadius: KdsRadius.mdRadius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
          child: Row(
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, color: colorScheme.onSurface.withValues(alpha: 0.7)),
                const SizedBox(width: KdsSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: KdsTypography.body.copyWith(color: colorScheme.onSurface)),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: KdsTypography.bodySmall.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.6)),
                      ),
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
