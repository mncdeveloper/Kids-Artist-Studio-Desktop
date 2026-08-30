import 'package:flutter/material.dart';

import 'aurora_list_tile.dart';

/// Settings-screen row: leading icon, title, optional subtitle, and a
/// trailing chevron (or a custom trailing widget, e.g. a `Switch`).
class AuroraSettingsTile extends StatelessWidget {
  const AuroraSettingsTile({
    required this.title,
    required this.icon,
    this.subtitle,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String title;
  final IconData icon;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraListTile(
      title: title,
      subtitle: subtitle,
      leadingIcon: icon,
      onTap: onTap,
      trailing: trailing ??
          (onTap == null
              ? null
              : Icon(Icons.chevron_right, color: colorScheme.onSurface.withValues(alpha: 0.4))),
    );
  }
}
