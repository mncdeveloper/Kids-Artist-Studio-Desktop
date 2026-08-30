import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';

/// Network-sourced image with rounded corners, a loading placeholder,
/// and a graceful error fallback.
///
/// Offline-first note (PDS-001 §16 / MDS-002): this widget is provided
/// for completeness of the component library, but Kids Artist Studio's
/// content is offline-first — feature code should prefer
/// [AuroraAssetImage] for bundled illustrations wherever possible.
class AuroraNetworkImage extends StatelessWidget {
  const AuroraNetworkImage({
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    super.key,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: borderRadius ?? KdsRadius.mdRadius,
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: colorScheme.surfaceContainerHighest,
            alignment: Alignment.center,
            child: const CircularProgressIndicator(strokeWidth: 2),
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          color: colorScheme.surfaceContainerHighest,
          alignment: Alignment.center,
          child: Icon(Icons.image_not_supported_outlined, color: colorScheme.onSurface.withValues(alpha: 0.4)),
        ),
      ),
    );
  }
}
