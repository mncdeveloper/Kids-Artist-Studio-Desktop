import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';

/// Wraps a card-like [child] with the "gentle scale on tap" interaction
/// described in MDS-001 §12 — scales down slightly on press, back up on
/// release, then fires [onTap].
class AnimatedCard extends StatefulWidget {
  const AnimatedCard({required this.child, this.onTap, super.key});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: KdsDurations.fast,
        child: widget.child,
      ),
    );
  }
}
