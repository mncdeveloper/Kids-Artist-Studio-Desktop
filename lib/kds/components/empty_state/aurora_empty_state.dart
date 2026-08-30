import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import '../buttons/aurora_button.dart';
import '../buttons/aurora_ghost_button.dart';

/// Standard empty-state layout: icon/illustration, title, subtitle, and
/// up to two actions.
///
/// Per MDS-001 §11 (Empty State Philosophy), copy should always
/// encourage action rather than highlight absence — that's the caller's
/// responsibility via [title]/[subtitle]; this widget only lays them out.
class AuroraEmptyState extends StatelessWidget {
  const AuroraEmptyState({
    required this.title,
    this.subtitle,
    this.icon = Icons.palette_outlined,
    this.illustration,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    super.key,
  });

  final String title;
  final String? subtitle;
  final IconData icon;

  /// Optional custom illustration widget. When provided, takes
  /// precedence over [icon].
  final Widget? illustration;

  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(KdsSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          illustration ??
              Icon(icon, size: 64, color: colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: KdsSpacing.lg),
          Text(
            title,
            textAlign: TextAlign.center,
            style: KdsTypography.title.copyWith(color: colorScheme.onSurface),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: KdsSpacing.sm),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: KdsTypography.body.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
          ],
          if (primaryActionLabel != null) ...[
            const SizedBox(height: KdsSpacing.lg),
            AuroraButton(label: primaryActionLabel!, onPressed: onPrimaryAction),
          ],
          if (secondaryActionLabel != null) ...[
            const SizedBox(height: KdsSpacing.sm),
            AuroraGhostButton(label: secondaryActionLabel!, onPressed: onSecondaryAction),
          ],
        ],
      ),
    );
  }
}
