import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Single-select choice chip — for mutually-exclusive option groups
/// (e.g. difficulty level in a Learn lesson).
class AuroraChoiceChip<T> extends StatelessWidget {
  const AuroraChoiceChip({
    required this.label,
    required this.value,
    required this.groupValue,
    this.icon,
    this.onSelected,
    super.key,
  });

  final String label;
  final T value;
  final T groupValue;
  final Widget? icon;
  final ValueChanged<T>? onSelected;

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = _selected ? colorScheme.primary.withValues(alpha: 0.12) : colorScheme.surface;
    final fg = _selected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.7);
    final borderColor = _selected ? colorScheme.primary : colorScheme.outline;

    return Material(
      color: Colors.transparent,
      borderRadius: KdsRadius.pillRadius,
      child: InkWell(
        borderRadius: KdsRadius.pillRadius,
        onTap: onSelected == null ? null : () => onSelected!(value),
        child: AnimatedContainer(
          duration: KdsDurations.fast,
          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.xs),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: KdsRadius.pillRadius,
            border: Border.all(color: borderColor, width: _selected ? 1.5 : 1.0),
            boxShadow: _selected ? [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              )
            ] : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                icon!,
                const SizedBox(width: KdsSpacing.xs),
              ],
              Text(
                label, 
                style: KdsTypography.caption.copyWith(
                  color: fg,
                  fontWeight: _selected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
