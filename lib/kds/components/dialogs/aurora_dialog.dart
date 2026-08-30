import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import '../buttons/aurora_button.dart';
import '../buttons/aurora_ghost_button.dart';

/// Standard Aurora modal dialog with title, message, and up to two
/// actions. Wraps `showDialog` for a consistent call site across
/// features.
class AuroraDialog extends StatelessWidget {
  const AuroraDialog({
    required this.title,
    this.message,
    this.content,
    this.confirmLabel,
    this.onConfirm,
    this.cancelLabel,
    this.onCancel,
    this.neutralLabel,
    this.onNeutral,
    super.key,
  });

  final String title;
  final String? message;
  final Widget? content;
  final String? confirmLabel;
  final VoidCallback? onConfirm;
  final String? cancelLabel;
  final VoidCallback? onCancel;
  final String? neutralLabel;
  final VoidCallback? onNeutral;

  static Future<void> show(
    BuildContext context, {
    required String title,
    String? message,
    Widget? content,
    String? confirmLabel,
    VoidCallback? onConfirm,
    String? cancelLabel,
    VoidCallback? onCancel,
    String? neutralLabel,
    VoidCallback? onNeutral,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => AuroraDialog(
        title: title,
        message: message,
        content: content,
        confirmLabel: confirmLabel,
        onConfirm: onConfirm,
        cancelLabel: cancelLabel,
        onCancel: onCancel,
        neutralLabel: neutralLabel,
        onNeutral: onNeutral,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasThreeActions = neutralLabel != null && confirmLabel != null && cancelLabel != null;

    return Dialog(
      backgroundColor: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: KdsRadius.lgRadius),
      child: Padding(
        padding: const EdgeInsets.all(KdsSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: KdsTypography.title.copyWith(color: colorScheme.onSurface)),
            if (message != null) ...[
              const SizedBox(height: KdsSpacing.sm),
              Text(message!, style: KdsTypography.body.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.75))),
            ],
            if (content != null) ...[
              const SizedBox(height: KdsSpacing.md),
              content!,
            ],
            const SizedBox(height: KdsSpacing.lg),
            if (hasThreeActions)
              _buildVerticalActions(context)
            else
              _buildHorizontalActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalActions(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (confirmLabel != null)
          AuroraButton(
            label: confirmLabel!,
            onPressed: onConfirm ?? () => Navigator.of(context).pop(),
            fullWidth: true,
          ),
        if (neutralLabel != null) ...[
          const SizedBox(height: KdsSpacing.sm),
          AuroraGhostButton(
            label: neutralLabel!,
            onPressed: onNeutral ?? () => Navigator.of(context).pop(),
            fullWidth: true,
          ),
        ],
        if (cancelLabel != null) ...[
          const SizedBox(height: KdsSpacing.sm),
          AuroraGhostButton(
            label: cancelLabel!,
            onPressed: onCancel ?? () => Navigator.of(context).pop(),
            fullWidth: true,
          ),
        ],
      ],
    );
  }

  Widget _buildHorizontalActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (neutralLabel != null) ...[
          AuroraGhostButton(
            label: neutralLabel!,
            onPressed: onNeutral ?? () => Navigator.of(context).pop(),
          ),
          const Spacer(),
        ],
        if (cancelLabel != null)
          AuroraGhostButton(
            label: cancelLabel!,
            onPressed: onCancel ?? () => Navigator.of(context).pop(),
          ),
        if (confirmLabel != null) ...[
          const SizedBox(width: KdsSpacing.sm),
          AuroraButton(
            label: confirmLabel!,
            onPressed: onConfirm ?? () => Navigator.of(context).pop(),
          ),
        ],
      ],
    );
  }
}
