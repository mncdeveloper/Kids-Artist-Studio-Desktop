import 'package:flutter/material.dart';

import '../../kds/components/components.dart';

/// Generic app-level empty state — a thin, semantically-named pass
/// through to [AuroraEmptyState] for call sites that want "empty" (not
/// "error", not "loading") without depending on the KDS component
/// directly.
///
/// Per MDS-001 §11: callers should phrase [title]/[subtitle] to
/// encourage action rather than highlight absence.
class AppEmptyView extends StatelessWidget {
  const AppEmptyView({
    required this.title,
    this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.primaryActionLabel,
    this.onPrimaryAction,
    super.key,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;

  @override
  Widget build(BuildContext context) {
    return AuroraEmptyState(
      icon: icon,
      title: title,
      subtitle: subtitle,
      primaryActionLabel: primaryActionLabel,
      onPrimaryAction: onPrimaryAction,
    );
  }
}
