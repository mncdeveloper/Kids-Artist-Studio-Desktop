import 'package:flutter/material.dart';

/// A wrapper that constrains the width of an image/content block on large screens
/// while allowing it to scale down on smaller ones. (Phase 2 Correction).
class ResponsiveImageContainer extends StatelessWidget {
  const ResponsiveImageContainer({
    required this.child,
    this.aspectRatio = 1.0,
    this.maxWidth = 600,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final Widget child;
  final double aspectRatio;
  final double maxWidth;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: child,
          ),
        ),
      ),
    );
  }
}
