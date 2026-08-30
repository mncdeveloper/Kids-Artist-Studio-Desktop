import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Toggleable filter chip — tap to enable/disable a filter criterion.
class AuroraFilterChip extends StatelessWidget {
  const AuroraFilterChip({
    required this.label,
    required this.selected,
    this.onChanged,
    super.key,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = selected ? colorScheme.primary : Colors.transparent;
    final fg = selected ? colorScheme.onPrimary : colorScheme.onSurface;
    final borderColor = selected ? colorScheme.primary : colorScheme.outline;

    return Material(
      color: Colors.transparent,
      borderRadius: KdsRadius.pillRadius,
      child: InkWell(
        borderRadius: KdsRadius.pillRadius,
        onTap: onChanged == null ? null : () => onChanged!(!selected),
        child: AnimatedContainer(
          duration: KdsDurations.fast,
          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.xs),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: KdsRadius.pillRadius,
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check, size: 14, color: fg),
                const SizedBox(width: KdsSpacing.xs),
              ],
              Text(label, style: KdsTypography.caption.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}
