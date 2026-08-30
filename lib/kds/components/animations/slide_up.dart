import 'package:flutter/material.dart';

import '../../design_tokens/animation.dart';
import '../../design_tokens/durations.dart';

/// Wraps [child] with a combined slide-up + fade-in entrance animation
/// (MDS-001 §12: "Card entrance: Fade + Slide").
class SlideUp extends StatefulWidget {
  const SlideUp({
    required this.child,
    this.duration = KdsDurations.normal,
    this.delay = Duration.zero,
    this.offset = 16,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Duration delay;
  final double offset;

  @override
  State<SlideUp> createState() => _SlideUpState();
}

class _SlideUpState extends State<SlideUp> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _curved = CurvedAnimation(parent: _controller, curve: KdsCurves.standard);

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
    return AnimatedBuilder(
      animation: _curved,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _curved.value,
          child: Transform.translate(
            offset: Offset(0, widget.offset * (1 - _curved.value)),
            child: child,
          ),
        );
      },
    );
  }
}
