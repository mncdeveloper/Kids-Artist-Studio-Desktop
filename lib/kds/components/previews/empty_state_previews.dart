import 'package:flutter/material.dart';

import '../empty_state/empty_state.dart';

class EmptyStatePreviews extends StatelessWidget {
  const EmptyStatePreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 320,
      child: AuroraEmptyState(
        title: "Let's create your first masterpiece!",
        subtitle: 'Tap Start Drawing to begin.',
        primaryActionLabel: 'Start Drawing',
        secondaryActionLabel: 'Browse Coloring Pages',
      ),
    );
  }
}
