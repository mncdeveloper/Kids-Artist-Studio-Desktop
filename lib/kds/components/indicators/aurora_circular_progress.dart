import 'package:flutter/material.dart';

/// Circular progress ring (determinate or indeterminate), optionally
/// showing a centered percentage label.
class AuroraCircularProgress extends StatelessWidget {
  const AuroraCircularProgress({
    this.value,
    this.size = 40,
    this.showLabel = false,
    super.key,
  });

  /// 0.0–1.0, or null for an indeterminate spinner.
  final double? value;
  final double size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: value,
            strokeWidth: 4,
            backgroundColor: colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
          if (showLabel && value != null)
            Text(
              '${(value! * 100).round()}%',
              style: TextStyle(fontSize: size * 0.22, color: colorScheme.onSurface),
            ),
        ],
      ),
    );
  }
}
