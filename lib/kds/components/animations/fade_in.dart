import 'package:flutter/material.dart';

import '../../design_tokens/animation.dart';
import '../../design_tokens/durations.dart';

/// Wraps [child] with a fade-in entrance animation, using KDS duration
/// and curve tokens (MDS-001 §12: "Card entrance: Fade + Slide").
class FadeIn extends StatefulWidget {
  const FadeIn({
    required this.child,
    this.duration = KdsDurations.normal,
    this.delay = Duration.zero,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Duration delay;

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _opacity = CurvedAnimation(parent: _controller, curve: KdsCurves.standard);

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}
