import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/gradients.dart';
import '../../design_tokens/opacity.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/shadows.dart';
import '../../design_tokens/spacing.dart';
import 'aurora_button_size.dart';

/// Primary filled Aurora button. Optionally renders with an Aurora
/// gradient background instead of a flat `colorScheme.primary` fill.
///
/// Consumes only design tokens (spacing, radius, typography, durations,
/// gradients) plus `Theme.of(context).colorScheme`, which is itself built
/// entirely from KDS tokens (see `kds/theme/`).
class AuroraButton extends StatefulWidget {
  const AuroraButton({
    required this.label,
    this.onPressed,
    this.size = AuroraButtonSize.medium,
    this.icon,
    this.loading = false,
    this.gradient = false,
    this.fullWidth = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AuroraButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool gradient;
  final bool fullWidth;

  @override
  State<AuroraButton> createState() => _AuroraButtonState();
}

class _AuroraButtonState extends State<AuroraButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _disabled => widget.onPressed == null || widget.loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final Widget content = widget.loading
        ? SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.onPrimary),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: AuroraButtonMetrics.iconSize(widget.size), color: colorScheme.onPrimary),
                const SizedBox(width: KdsSpacing.sm),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AuroraButtonMetrics.labelStyle(widget.size).copyWith(color: colorScheme.onPrimary),
                ),
              ),
            ],
          );

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: SizedBox(
          width: widget.fullWidth ? double.infinity : null,
          child: AnimatedOpacity(
            duration: KdsDurations.fast,
            opacity: _disabled && !widget.loading ? KdsOpacity.disabled : 1,
            child: Material(
              color: Colors.transparent,
              borderRadius: KdsRadius.mdRadius,
              child: InkWell(
                borderRadius: KdsRadius.mdRadius,
                onTap: _disabled ? null : widget.onPressed,
                child: Container(
                  height: AuroraButtonMetrics.height(widget.size),
                  padding: AuroraButtonMetrics.padding(widget.size),
                  decoration: BoxDecoration(
                    borderRadius: KdsRadius.mdRadius,
                    gradient: widget.gradient ? KdsGradients.auroraHero : null,
                    color: widget.gradient ? null : colorScheme.primary,
                    boxShadow: _disabled ? null : KdsShadows.subtle,
                  ),
                  alignment: Alignment.center,
                  child: content,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
