import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/elevation.dart';
import '../../design_tokens/gradients.dart';
import '../../design_tokens/opacity.dart';

/// Aurora floating action button. Supports an optional gradient fill and
/// an extended (label + icon) layout.
class AuroraFAB extends StatelessWidget {
  const AuroraFAB({
    required this.icon,
    this.onPressed,
    this.label,
    this.gradient = false,
    this.loading = false,
    super.key,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? label;
  final bool gradient;
  final bool loading;

  bool get _disabled => onPressed == null || loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final iconWidget = loading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.onPrimary),
            ),
          )
        : Icon(icon, color: colorScheme.onPrimary);

    return AnimatedOpacity(
      duration: KdsDurations.fast,
      opacity: _disabled && !loading ? KdsOpacity.disabled : 1,
      child: gradient
          ? Container(
              decoration: BoxDecoration(
                gradient: KdsGradients.auroraHero,
                shape: label == null ? BoxShape.circle : BoxShape.rectangle,
                borderRadius: label == null ? null : BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.35),
                    blurRadius: KdsElevation.level8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                shape: label == null
                    ? const CircleBorder()
                    : RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                child: InkWell(
                  customBorder: label == null
                      ? const CircleBorder()
                      : RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                  onTap: _disabled ? null : onPressed,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: label == null ? 16 : 20, vertical: 16),
                    child: label == null
                        ? iconWidget
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              iconWidget,
                              const SizedBox(width: 8),
                              Text(label!, style: TextStyle(color: colorScheme.onPrimary)),
                            ],
                          ),
                  ),
                ),
              ),
            )
          : (label == null
              ? FloatingActionButton(
                  onPressed: _disabled ? null : onPressed,
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  child: iconWidget,
                )
              : FloatingActionButton.extended(
                  onPressed: _disabled ? null : onPressed,
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  icon: iconWidget,
                  label: Text(label!),
                )),
    );
  }
}
