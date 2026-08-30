import 'package:flutter/material.dart';

import '../cards/cards.dart';
import '../../design_tokens/gradients.dart';
import 'preview_scaffold.dart';

class CardPreviews extends StatelessWidget {
  const CardPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PreviewVariantRow(variants: {
          'Filled': SizedBox(
            width: 160,
            child: AuroraCard(child: const Text('Filled card')),
          ),
          'Outlined': SizedBox(
            width: 160,
            child: AuroraCard(variant: AuroraCardVariant.outlined, child: const Text('Outlined card')),
          ),
          'Info card': const SizedBox(
            width: 220,
            child: AuroraInfoCard(icon: Icons.palette, title: '12 artworks', subtitle: 'This week'),
          ),
          'Feature card': const SizedBox(
            width: 180,
            child: AuroraFeatureCard(icon: Icons.brush, title: 'Coloring Pages', description: 'Pick a page'),
          ),
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: 320,
          child: AuroraHeroCard(title: "Today's Challenge", subtitle: 'Draw your favorite animal'),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 320,
          height: 140,
          child: DecoratedBox(
            decoration: const BoxDecoration(gradient: KdsGradients.auroraOcean),
            child: const AuroraGlassCard(child: Text('Glass card over a gradient', style: TextStyle(color: Colors.white))),
          ),
        ),
        const SizedBox(height: 16),
        PreviewLightDark(
          builder: (context) => SizedBox(width: 160, child: AuroraCard(child: const Text('Themed card'))),
        ),
      ],
    );
  }
}
