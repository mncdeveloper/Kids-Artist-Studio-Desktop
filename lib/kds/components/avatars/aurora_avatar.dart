import 'package:flutter/material.dart';

/// Size variants for [AuroraAvatar] / [AuroraGradientAvatar].
enum AuroraAvatarSize { small, medium, large }

double avatarDimension(AuroraAvatarSize size) {
  switch (size) {
    case AuroraAvatarSize.small:
      return 32;
    case AuroraAvatarSize.medium:
      return 48;
    case AuroraAvatarSize.large:
      return 72;
  }
}

/// Circular avatar showing an image, or initials as a fallback.
class AuroraAvatar extends StatelessWidget {
  const AuroraAvatar({
    this.imageProvider,
    this.initials,
    this.size = AuroraAvatarSize.medium,
    super.key,
  });

  final ImageProvider? imageProvider;
  final String? initials;
  final AuroraAvatarSize size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dimension = avatarDimension(size);

    return CircleAvatar(
      radius: dimension / 2,
      backgroundColor: colorScheme.primary.withValues(alpha: 0.15),
      backgroundImage: imageProvider,
      child: imageProvider == null && initials != null
          ? Text(
              initials!,
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: dimension * 0.36,
              ),
            )
          : null,
    );
  }
}
