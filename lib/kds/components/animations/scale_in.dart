import 'package:flutter/material.dart';

import '../../design_tokens/animation.dart';
import '../../design_tokens/durations.dart';

/// Wraps [child] with a gentle scale-in entrance animation. Also
/// suitable for the "gentle scale on tap" button feedback described in
/// MDS-001 §12 when driven manually via [scale].
class ScaleIn extends StatefulWidget {
  const ScaleIn({
    required this.child,
    this.duration = KdsDurations.fast,
    this.delay = Duration.zero,
    this.beginScale = 0.92,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Duration delay;
  final double beginScale;

  @override
  State<ScaleIn> createState() => _ScaleInState();
}

class _ScaleInState extends State<ScaleIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _scale = Tween<double>(begin: widget.beginScale, end: 1)
      .animate(CurvedAnimation(parent: _controller, curve: KdsCurves.fastOutSlowIn));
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
    return FadeTransition(
      opacity: _opacity,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}
