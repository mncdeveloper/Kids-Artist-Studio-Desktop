import 'package:flutter/material.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../../../kds/components/dialogs/aurora_dialog.dart';

/// User's response to the drawing save/exit decision dialog.
enum DrawingSaveDecision { 
  /// Save as new artwork (New Drawing flow).
  save, 
  /// Update existing artwork (Existing Artwork flow).
  update, 
  /// Create a new copy of existing artwork (Existing Artwork flow).
  saveAsNew, 
  /// Abandon changes.
  discard, 
  /// Stay on canvas.
  cancel 
}

/// Helper to show the standardized drawing save decision dialog.
Future<DrawingSaveDecision?> showDrawingSaveDialog({
  required BuildContext context,
  required bool isExistingArtwork,
}) async {
  DrawingSaveDecision? result;

  final l10n = AppLocalizations.of(context)!;

  if (isExistingArtwork) {
    await AuroraDialog.show(
      context,
      title: l10n.drawSaveChangesTitle,
      confirmLabel: l10n.drawUpdateAction,
      onConfirm: () {
        result = DrawingSaveDecision.update;
        Navigator.of(context).pop();
      },
      neutralLabel: l10n.drawSaveAsNewAction,
      onNeutral: () {
        result = DrawingSaveDecision.saveAsNew;
        Navigator.of(context).pop();
      },
      cancelLabel: l10n.drawDiscard,
      onCancel: () {
        result = DrawingSaveDecision.discard;
        Navigator.of(context).pop();
      },
    );
  } else {
    await AuroraDialog.show(
      context,
      title: l10n.drawSaveDrawingTitle,
      message: l10n.drawDiscardDrawingMessage,
      confirmLabel: l10n.commonSave,
      onConfirm: () {
        result = DrawingSaveDecision.save;
        Navigator.of(context).pop();
      },
      neutralLabel: l10n.drawDiscard,
      onNeutral: () {
        result = DrawingSaveDecision.discard;
        Navigator.of(context).pop();
      },
      cancelLabel: l10n.drawKeepEditing,
      onCancel: () {
        result = DrawingSaveDecision.cancel;
        Navigator.of(context).pop();
      },
    );
  }

  return result;
}
