import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/shadows.dart';
import '../../design_tokens/spacing.dart';

/// Generic themed surface container — a token-driven alternative to a
/// raw `Container` for simple grouped content that doesn't need the
/// full `AuroraCard` treatment (no elevation/ink by default).
class AuroraContainer extends StatelessWidget {
  const AuroraContainer({
    required this.child,
    this.padding = const EdgeInsets.all(KdsSpacing.md),
    this.withShadow = false,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool withShadow;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: KdsRadius.mdRadius,
        boxShadow: withShadow ? KdsShadows.soft : null,
      ),
      child: child,
    );
  }
}
