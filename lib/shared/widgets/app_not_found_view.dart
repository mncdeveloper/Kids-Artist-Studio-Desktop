import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../kds/components/components.dart';

/// 404 / unknown-route fallback, wired as `GoRouter.errorBuilder` in
/// `app/router/app_router.dart`.
class AppNotFoundView extends StatelessWidget {
  const AppNotFoundView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuroraScaffold(
      body: AuroraEmptyState(
        icon: Icons.map_outlined,
        title: "We couldn't find that page",
        subtitle: "Let's get you back to the Studio.",
        primaryActionLabel: 'Go to Studio',
        onPrimaryAction: () => context.goNamed('root'),
      ),
    );
  }
}
