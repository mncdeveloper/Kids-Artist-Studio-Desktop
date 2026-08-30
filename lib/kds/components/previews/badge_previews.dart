import 'package:flutter/material.dart';

import '../badges/badges.dart';
import 'preview_scaffold.dart';

class BadgePreviews extends StatelessWidget {
  const BadgePreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return PreviewVariantRow(variants: {
      'Badge': const AuroraBadge(label: 'New'),
      'Notification dot': AuroraBadge.wrap(
        child: const Icon(Icons.notifications_outlined, size: 28),
        badge: const NotificationBadge(),
      ),
      'Notification count': AuroraBadge.wrap(
        child: const Icon(Icons.notifications_outlined, size: 28),
        badge: const NotificationBadge(count: 4),
      ),
      'Status success': const StatusBadge(label: 'Completed', status: AuroraStatus.success),
      'Status warning': const StatusBadge(label: 'In Progress', status: AuroraStatus.warning),
      'Status error': const StatusBadge(label: 'Failed', status: AuroraStatus.error),
      'Status info': const StatusBadge(label: 'New', status: AuroraStatus.info),
    });
  }
}
