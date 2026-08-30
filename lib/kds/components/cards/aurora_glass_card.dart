import 'dart:ui';

import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';

/// Frosted "glassmorphism" card — semi-transparent, blurred backdrop.
/// Intended to sit above an illustration, gradient, or image background.
class AuroraGlassCard extends StatelessWidget {
  const AuroraGlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(KdsSpacing.md),
    this.blurSigma = 16,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final overlay = brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.35);
    final borderColor = brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.white.withValues(alpha: 0.5);

    return ClipRRect(
      borderRadius: KdsRadius.lgRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: overlay,
            borderRadius: KdsRadius.lgRadius,
            border: Border.all(color: borderColor),
          ),
          child: child,
        ),
      ),
    );
  }
}
