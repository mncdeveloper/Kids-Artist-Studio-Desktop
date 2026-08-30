import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/opacity.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import 'aurora_button_size.dart';

/// Ghost (text-only, no border/fill) Aurora button — for the lowest
/// visual-weight actions.
class AuroraGhostButton extends StatelessWidget {
  const AuroraGhostButton({
    required this.label,
    this.onPressed,
    this.size = AuroraButtonSize.medium,
    this.icon,
    this.loading = false,
    this.fullWidth = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AuroraButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool fullWidth;

  bool get _disabled => onPressed == null || loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final Widget content = loading
        ? SizedBox(
            height: 16,
            width: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AuroraButtonMetrics.iconSize(size), color: colorScheme.primary),
                const SizedBox(width: KdsSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AuroraButtonMetrics.labelStyle(size).copyWith(color: colorScheme.primary),
                ),
              ),
            ],
          );

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: AnimatedOpacity(
        duration: KdsDurations.fast,
        opacity: _disabled && !loading ? KdsOpacity.disabled : 1,
        child: Material(
          color: Colors.transparent,
          borderRadius: KdsRadius.mdRadius,
          child: InkWell(
            borderRadius: KdsRadius.mdRadius,
            onTap: _disabled ? null : onPressed,
            child: Container(
              height: AuroraButtonMetrics.height(size),
              padding: AuroraButtonMetrics.padding(size),
              alignment: Alignment.center,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
