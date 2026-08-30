import 'package:flutter/material.dart';

import '../../kds/components/components.dart';

/// App-level error state — icon, message, and an optional retry action,
/// built from Aurora components only.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    this.title = 'Something went wrong',
    this.message,
    this.onRetry,
    super.key,
  });

  final String title;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AuroraEmptyState(
      icon: Icons.error_outline,
      title: title,
      subtitle: message,
      primaryActionLabel: onRetry == null ? null : 'Try again',
      onPrimaryAction: onRetry,
    );
  }
}
