import 'package:flutter/material.dart';

import '../surfaces/surfaces.dart';

class SurfacePreviews extends StatelessWidget {
  const SurfacePreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuroraContainer(withShadow: true, child: const Text('AuroraContainer with shadow')),
          const AuroraSpacer.vertical(AuroraSpacer.md),
          const AuroraDivider(),
          const AuroraSpacer.vertical(AuroraSpacer.md),
          const AuroraContainer(child: Text('AuroraContainer flat')),
        ],
      ),
    );
  }
}
