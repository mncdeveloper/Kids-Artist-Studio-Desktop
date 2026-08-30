import 'package:flutter/material.dart';

import '../../design_tokens/typography.dart';

/// Small circular numeric/dot badge — typically anchored to an icon via
/// [AuroraBadge.wrap].
class NotificationBadge extends StatelessWidget {
  const NotificationBadge({this.count, super.key});

  /// When null, renders as a plain dot (unread indicator). When set,
  /// renders the count (capped display at 99+).
  final int? count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (count == null) {
      return Container(
        height: 10,
        width: 10,
        decoration: BoxDecoration(color: colorScheme.error, shape: BoxShape.circle),
      );
    }

    final display = count! > 99 ? '99+' : '$count';

    return Container(
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: colorScheme.error, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        display,
        style: KdsTypography.caption.copyWith(color: colorScheme.onError, fontSize: 10),
      ),
    );
  }
}
