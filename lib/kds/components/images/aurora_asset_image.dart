import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';

/// Bundled-asset image with rounded corners — the preferred image
/// widget for Kids Artist Studio's offline-first illustrations
/// (assets/illustrations, assets/benzy, assets/learn, etc.).
class AuroraAssetImage extends StatelessWidget {
  const AuroraAssetImage({
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    super.key,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? KdsRadius.mdRadius,
      child: Image.asset(assetPath, width: width, height: height, fit: fit),
    );
  }
}
