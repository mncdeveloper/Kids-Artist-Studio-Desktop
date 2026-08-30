import 'package:flutter/material.dart';

import '../../design_tokens/gradients.dart';
import 'aurora_avatar.dart';

/// Circular avatar with an Aurora gradient ring border around the
/// content — used to highlight active/selected users or the "Benzy"
/// mascot avatar.
class AuroraGradientAvatar extends StatelessWidget {
  const AuroraGradientAvatar({
    this.imageProvider,
    this.initials,
    this.size = AuroraAvatarSize.medium,
    this.gradient = KdsGradients.auroraHero,
    this.ringWidth = 3,
    super.key,
  });

  final ImageProvider? imageProvider;
  final String? initials;
  final AuroraAvatarSize size;
  final LinearGradient gradient;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    final dimension = avatarDimension(size);

    return Container(
      height: dimension + ringWidth * 2,
      width: dimension + ringWidth * 2,
      decoration: BoxDecoration(gradient: gradient, shape: BoxShape.circle),
      padding: EdgeInsets.all(ringWidth),
      child: Container(
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, shape: BoxShape.circle),
        padding: const EdgeInsets.all(2),
        child: AuroraAvatar(imageProvider: imageProvider, initials: initials, size: size),
      ),
    );
  }
}
