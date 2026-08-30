import 'dart:ui';
import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/shadows.dart';

/// Reusable premium glass surface component (Premium 2026).
/// 
/// Combines [BackdropFilter] for blur, translucent background, 
/// a subtle border highlight, and soft shadows.
class AuroraGlassSurface extends StatelessWidget {
  const AuroraGlassSurface({
    required this.child,
    this.blur = 20.0,
    this.opacity = 0.65,
    this.borderRadius,
    this.padding = EdgeInsets.zero,
    this.borderWidth = 1.0,
    this.shadows = KdsShadows.glassAmbient,
    this.showBlur = true,
    super.key,
  });

  final Widget child;
  final double blur;
  final double opacity;
  final BorderRadius? borderRadius;
  final EdgeInsets padding;
  final double borderWidth;
  final List<BoxShadow> shadows;
  final bool showBlur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = borderRadius ?? KdsRadius.lgRadius;

    // Use semantic glass tokens if they exist in theme, otherwise derive from surface
    final glassColor = colorScheme.surface.withValues(alpha: opacity);
    final borderColor = colorScheme.onSurface.withValues(alpha: 0.15);

    Widget content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: glassColor,
        borderRadius: radius,
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      child: child,
    );

    if (showBlur && blur > 0) {
      content = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: content,
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: shadows,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: content,
      ),
    );
  }
}
