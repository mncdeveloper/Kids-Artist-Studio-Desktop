import 'package:flutter/material.dart';

import '../avatars/avatars.dart';
import 'preview_scaffold.dart';

class AvatarPreviews extends StatelessWidget {
  const AvatarPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewVariantRow(variants: {
      'Small': const AuroraAvatar(initials: 'A', size: AuroraAvatarSize.small),
      'Medium': const AuroraAvatar(initials: 'KP', size: AuroraAvatarSize.medium),
      'Large': const AuroraAvatar(initials: 'KP', size: AuroraAvatarSize.large),
      'Gradient ring': const AuroraGradientAvatar(initials: 'B'),
    });
  }
}
