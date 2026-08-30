import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../animations/animations.dart';
import 'preview_scaffold.dart';

class AnimationPreviews extends StatefulWidget {
  const AnimationPreviews({super.key});

  @override
  State<AnimationPreviews> createState() => _AnimationPreviewsState();
}

class _AnimationPreviewsState extends State<AnimationPreviews> {
  Key _replayKey = UniqueKey();

  Widget _swatch(Color color) => Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(color: color, borderRadius: KdsRadius.mdRadius),
      );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KeyedSubtree(
          key: _replayKey,
          child: PreviewVariantRow(variants: {
            'FadeIn': FadeIn(child: _swatch(colorScheme.primary)),
            'SlideUp': SlideUp(child: _swatch(colorScheme.secondary)),
            'ScaleIn': ScaleIn(child: _swatch(colorScheme.error)),
            'AnimatedCard (tap it)': AnimatedCard(onTap: () {}, child: _swatch(colorScheme.primary)),
          }),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => _replayKey = UniqueKey()),
          child: const Text('Replay entrance animations'),
        ),
        const SizedBox(height: 8),
        KeyedSubtree(
          key: ValueKey('stagger-$_replayKey'),
          child: StaggerColumn(children: [
            _swatch(colorScheme.primary),
            const SizedBox(height: 8),
            _swatch(colorScheme.secondary),
            const SizedBox(height: 8),
            _swatch(colorScheme.error),
          ]),
        ),
      ],
    );
  }
}
