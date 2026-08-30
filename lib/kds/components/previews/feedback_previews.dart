import 'package:flutter/material.dart';

import '../buttons/aurora_ghost_button.dart';
import '../feedback/feedback.dart';
import 'preview_scaffold.dart';

/// Snackbars are transient overlays, so the preview shows trigger
/// buttons for each severity variant.
class FeedbackPreviews extends StatelessWidget {
  const FeedbackPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewVariantRow(variants: {
      'Info': AuroraGhostButton(
        label: 'Show info snackbar',
        onPressed: () => AuroraSnackBar.show(context, message: 'Saved as draft'),
      ),
      'Success': AuroraGhostButton(
        label: 'Show success snackbar',
        onPressed: () => AuroraSnackBar.show(
          context,
          message: 'Artwork saved!',
          variant: AuroraSnackBarVariant.success,
        ),
      ),
      'Error': AuroraGhostButton(
        label: 'Show error snackbar',
        onPressed: () => AuroraSnackBar.show(
          context,
          message: 'Could not save artwork',
          variant: AuroraSnackBarVariant.error,
        ),
      ),
    });
  }
}
