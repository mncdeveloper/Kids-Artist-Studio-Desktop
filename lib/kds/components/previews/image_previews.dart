import 'package:flutter/material.dart';

import 'preview_scaffold.dart';

/// Previews for AuroraNetworkImage / AuroraAssetImage.
///
/// No live network call or bundled asset is exercised here (no assets
/// are shipped yet per ETS-01/02 limitations) — this section documents
/// the intended usage and error/loading affordances instead of loading
/// real image bytes, to keep the dev preview usable offline.
class ImagePreviews extends StatelessWidget {
  const ImagePreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return const PreviewVariantRow(variants: {
      'AuroraAssetImage': _Note('Renders assets/... via Image.asset with rounded corners.'),
      'AuroraNetworkImage': _Note('Renders a URL via Image.network with loading + error states.'),
    });
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 200, child: Text(text, style: Theme.of(context).textTheme.bodySmall));
  }
}
