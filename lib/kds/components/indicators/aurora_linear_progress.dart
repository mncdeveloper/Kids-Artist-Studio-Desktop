import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';

/// Linear progress bar (determinate or indeterminate), rounded to match
/// the Aurora visual language.
class AuroraLinearProgress extends StatelessWidget {
  const AuroraLinearProgress({this.value, super.key});

  /// 0.0–1.0, or null for an indeterminate (looping) bar.
  final double? value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: KdsRadius.pillRadius,
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        backgroundColor: colorScheme.surfaceContainerHighest,
        valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
      ),
    );
  }
}
