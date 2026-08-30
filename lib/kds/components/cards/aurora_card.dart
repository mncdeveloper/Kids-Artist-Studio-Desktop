import 'package:flutter/material.dart';

import '../../design_tokens/elevation.dart';
import '../../design_tokens/radius.dart';
import '../../design_tokens/shadows.dart';
import '../../design_tokens/spacing.dart';

/// Visual variants for [AuroraCard].
enum AuroraCardVariant { filled, outlined }

/// Base Aurora card surface — the foundation the other card widgets in
/// this folder build on. Consumes only design tokens plus
/// `Theme.of(context).colorScheme`.
class AuroraCard extends StatelessWidget {
  const AuroraCard({
    required this.child,
    this.variant = AuroraCardVariant.filled,
    this.padding = const EdgeInsets.all(KdsSpacing.md),
    this.margin,
    this.onTap,
    super.key,
  });

  final Widget child;
  final AuroraCardVariant variant;
  final EdgeInsets padding;
  final EdgeInsets? margin;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final outlined = variant == AuroraCardVariant.outlined;

    return Container(
      margin: margin,
      child: Material(
        color: colorScheme.surface,
        elevation: outlined ? KdsElevation.level0 : KdsElevation.level1,
        borderRadius: KdsRadius.lgRadius,
        shadowColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: KdsRadius.lgRadius,
            border: outlined ? Border.all(color: colorScheme.outline) : null,
            boxShadow: outlined ? null : KdsShadows.soft,
          ),
          child: InkWell(
            borderRadius: KdsRadius.lgRadius,
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
