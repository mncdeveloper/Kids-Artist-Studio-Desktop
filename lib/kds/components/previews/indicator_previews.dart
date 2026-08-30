import 'package:flutter/material.dart';

import '../indicators/indicators.dart';
import 'preview_scaffold.dart';

class IndicatorPreviews extends StatelessWidget {
  const IndicatorPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewVariantRow(variants: {
          'Circular indeterminate': const AuroraCircularProgress(),
          'Circular determinate': const AuroraCircularProgress(value: 0.65, showLabel: true),
          'Small': const AuroraCircularProgress(value: 0.4, size: 24),
          'Large': const AuroraCircularProgress(value: 0.8, size: 64, showLabel: true),
        }),
        const SizedBox(height: 12),
        const SizedBox(width: 240, child: AuroraLinearProgress(value: 0.5)),
        const SizedBox(height: 8),
        const SizedBox(width: 240, child: AuroraLinearProgress()),
        const SizedBox(height: 16),
        const SizedBox(height: 80, child: AuroraLoading(label: 'Loading gallery…')),
      ],
    );
  }
}
