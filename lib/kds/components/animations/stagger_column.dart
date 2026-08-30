import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import 'slide_up.dart';

/// Lays out [children] in a `Column`, wrapping each in [SlideUp] with a
/// progressively increasing delay — a staggered list/section entrance.
class StaggerColumn extends StatelessWidget {
  const StaggerColumn({
    required this.children,
    this.staggerInterval = const Duration(milliseconds: 60),
    this.crossAxisAlignment = CrossAxisAlignment.start,
    super.key,
  });

  final List<Widget> children;
  final Duration staggerInterval;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < children.length; i++)
          SlideUp(
            duration: KdsDurations.normal,
            delay: staggerInterval * i,
            child: children[i],
          ),
      ],
    );
  }
}
