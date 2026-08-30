import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';

/// Standard Aurora modal bottom sheet shell — rounded top corners, a
/// drag handle, and token-driven padding. Wraps `showModalBottomSheet`.
class AuroraBottomSheet extends StatelessWidget {
  const AuroraBottomSheet({required this.child, super.key});

  final Widget child;

  static Future<T?> show<T>(BuildContext context, {required Widget child}) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AuroraBottomSheet(child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(KdsSpacing.lg, KdsSpacing.sm, KdsSpacing.lg, KdsSpacing.xl),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(KdsRadius.xl)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 4,
            width: 40,
            margin: const EdgeInsets.only(bottom: KdsSpacing.md),
            decoration: BoxDecoration(
              color: colorScheme.onSurface.withValues(alpha: 0.2),
              borderRadius: KdsRadius.pillRadius,
            ),
          ),
          child,
        ],
      ),
    );
  }
}
