import 'package:flutter/material.dart';

/// Full-bleed centered loading spinner — for whole-screen/whole-section
/// loading states.
class AuroraLoading extends StatelessWidget {
  const AuroraLoading({this.label, super.key});

  final String? label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: colorScheme.primary),
          if (label != null) ...[
            const SizedBox(height: 12),
            Text(label!, style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.7))),
          ],
        ],
      ),
    );
  }
}
