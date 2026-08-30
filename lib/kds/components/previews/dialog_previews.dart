import 'package:flutter/material.dart';

import '../buttons/aurora_button.dart';
import '../buttons/aurora_outlined_button.dart';
import '../dialogs/dialogs.dart';
import 'preview_scaffold.dart';

/// Dialogs and bottom sheets are overlays, so the preview shows trigger
/// buttons rather than a static render.
class DialogPreviews extends StatelessWidget {
  const DialogPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewVariantRow(variants: {
      'AuroraDialog': AuroraButton(
        label: 'Show dialog',
        onPressed: () => AuroraDialog.show(
          context,
          title: 'Delete artwork?',
          message: 'This cannot be undone.',
          confirmLabel: 'Delete',
          cancelLabel: 'Cancel',
        ),
      ),
      'AuroraBottomSheet': AuroraOutlinedButton(
        label: 'Show bottom sheet',
        onPressed: () => AuroraBottomSheet.show<void>(
          context,
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text('Bottom sheet content'),
          ),
        ),
      ),
    });
  }
}
