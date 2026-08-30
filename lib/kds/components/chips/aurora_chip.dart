import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Static, non-interactive Aurora chip (tag/label pill).
class AuroraChip extends StatelessWidget {
  const AuroraChip({
    required this.label,
    this.icon,
    this.selected = false,
    super.key,
  });

  final String label;
  final IconData? icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = selected ? colorScheme.primary : colorScheme.surfaceContainerHighest;
    final fg = selected ? colorScheme.onPrimary : colorScheme.onSurface;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.xs),
      decoration: BoxDecoration(color: bg, borderRadius: KdsRadius.pillRadius),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: KdsSpacing.xs),
          ],
          Text(label, style: KdsTypography.caption.copyWith(color: fg)),
        ],
      ),
    );
  }
}
