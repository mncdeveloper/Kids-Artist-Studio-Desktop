import 'package:flutter/material.dart';

import '../chips/chips.dart';
import 'preview_scaffold.dart';

class ChipPreviews extends StatelessWidget {
  const ChipPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewVariantRow(variants: {
          'Chip': const AuroraChip(label: 'Animals'),
          'Chip selected': const AuroraChip(label: 'Animals', selected: true),
          'Chip w/ icon': const AuroraChip(label: 'Favorites', icon: Icons.favorite),
          'Filter chip off': AuroraFilterChip(label: 'Easy', selected: false, onChanged: (_) {}),
          'Filter chip on': AuroraFilterChip(label: 'Easy', selected: true, onChanged: (_) {}),
          'Choice chip': AuroraChoiceChip<String>(label: 'Medium', value: 'medium', groupValue: 'medium', onSelected: (_) {}),
        }),
        const SizedBox(height: 16),
        PreviewLightDark(builder: (context) => const AuroraChip(label: 'Themed chip', selected: true)),
      ],
    );
  }
}
