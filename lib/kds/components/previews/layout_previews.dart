import 'package:flutter/material.dart';

import '../layout/layout.dart';

class LayoutPreviews extends StatelessWidget {
  const LayoutPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: AuroraSectionHeader(
        title: 'My Gallery',
        subtitle: 'Your recent artworks',
        actionLabel: 'See all',
        onAction: () {},
      ),
    );
  }
}
