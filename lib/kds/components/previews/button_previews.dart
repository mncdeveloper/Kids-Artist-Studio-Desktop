import 'package:flutter/material.dart';

import '../buttons/buttons.dart';
import 'preview_scaffold.dart';

/// Preview coverage for the buttons/ folder: AuroraButton,
/// AuroraOutlinedButton, AuroraGhostButton, AuroraIconButton, AuroraFAB.
class ButtonPreviews extends StatelessWidget {
  const ButtonPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewVariantRow(variants: {
          'Default': AuroraButton(label: 'Start Drawing', onPressed: () {}),
          'Disabled': const AuroraButton(label: 'Start Drawing', onPressed: null),
          'Loading': AuroraButton(label: 'Start Drawing', onPressed: () {}, loading: true),
          'Small': AuroraButton(label: 'Small', onPressed: () {}, size: AuroraButtonSize.small),
          'Large': AuroraButton(label: 'Large', onPressed: () {}, size: AuroraButtonSize.large),
          'Gradient': AuroraButton(label: 'Gradient', onPressed: () {}, gradient: true),
          'With icon': AuroraButton(label: 'Save', onPressed: () {}, icon: Icons.check),
        }),
        const SizedBox(height: 16),
        PreviewVariantRow(variants: {
          'Outlined default': AuroraOutlinedButton(label: 'Cancel', onPressed: () {}),
          'Outlined disabled': const AuroraOutlinedButton(label: 'Cancel', onPressed: null),
          'Ghost default': AuroraGhostButton(label: 'Skip', onPressed: () {}),
          'Ghost disabled': const AuroraGhostButton(label: 'Skip', onPressed: null),
        }),
        const SizedBox(height: 16),
        PreviewVariantRow(variants: {
          'Icon default': AuroraIconButton(icon: Icons.favorite_border, onPressed: () {}),
          'Icon filled': AuroraIconButton(icon: Icons.favorite, onPressed: () {}, filled: true),
          'Icon disabled': const AuroraIconButton(icon: Icons.favorite_border, onPressed: null),
          'Icon loading': AuroraIconButton(icon: Icons.favorite_border, onPressed: () {}, loading: true),
          'FAB default': AuroraFAB(icon: Icons.brush, onPressed: () {}),
          'FAB gradient': AuroraFAB(icon: Icons.brush, onPressed: () {}, gradient: true),
          'FAB extended': AuroraFAB(icon: Icons.add, label: 'New', onPressed: () {}),
        }),
        const SizedBox(height: 16),
        PreviewLightDark(
          builder: (context) => AuroraButton(label: 'Start Drawing', onPressed: () {}, gradient: true),
        ),
      ],
    );
  }
}
