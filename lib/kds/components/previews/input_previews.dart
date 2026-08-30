import 'package:flutter/material.dart';

import '../inputs/inputs.dart';
import 'preview_scaffold.dart';

class InputPreviews extends StatelessWidget {
  const InputPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 280,
          child: AuroraTextField(label: 'Artwork name', hint: 'My masterpiece'),
        ),
        const SizedBox(height: 12),
        const SizedBox(
          width: 280,
          child: AuroraTextField(label: 'Disabled field', hint: 'Not editable', enabled: false),
        ),
        const SizedBox(height: 12),
        const SizedBox(
          width: 280,
          child: AuroraTextField(label: 'With error', errorText: 'This field is required'),
        ),
        const SizedBox(height: 12),
        const SizedBox(width: 280, child: AuroraSearchField()),
        const SizedBox(height: 12),
        const SizedBox(width: 280, child: AuroraPasswordField()),
        const SizedBox(height: 16),
        PreviewLightDark(
          builder: (context) => const SizedBox(width: 240, child: AuroraTextField(label: 'Themed field')),
        ),
      ],
    );
  }
}
