import 'dart:ui';
import 'package:flutter/material.dart';
import '../../domain/entities/lesson.dart';

/// Animation states for the demonstration engine.
enum DemonstrationState { idle, playing, completed }

/// A reusable engine that renders animated drawing strokes (Feature-08B-2).
///
/// Consumes [StepDemonstration] data and plays it sequentially using 
/// normalized coordinates (1000x1000) to ensure scaling across devices.
class StrokeDemonstrationPlayer extends StatefulWidget {
  const StrokeDemonstrationPlayer({
    required this.demonstration,
    this.strokeColor,
    super.key,
  });

  final StepDemonstration demonstration;
  final Color? strokeColor;

  @override
  State<StrokeDemonstrationPlayer> createState() => _StrokeDemonstrationPlayerState();
}

class _StrokeDemonstrationPlayerState extends State<StrokeDemonstrationPlayer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  DemonstrationState _state = DemonstrationState.idle;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _calculateTotalDuration(),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _state = DemonstrationState.completed);
      }
    });

    _startPlayback();
  }

  @override
  void didUpdateWidget(StrokeDemonstrationPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.demonstration != oldWidget.demonstration) {
      _controller.duration = _calculateTotalDuration();
      _startPlayback();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Duration _calculateTotalDuration() {
    return widget.demonstration.strokes.fold(
      Duration.zero,
      (total, stroke) => total + stroke.duration + stroke.delay,
    );
  }

  void _startPlayback() {
    _controller.reset();
    setState(() => _state = DemonstrationState.playing);
    _controller.forward();
  }

  void _handleReplay() {
    _startPlayback();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = widget.strokeColor ?? theme.colorScheme.primary;

    return Stack(
      children: [
        // The Drawing Canvas
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _DemonstrationPainter(
                  demonstration: widget.demonstration,
                  progress: _controller.value,
                  color: color,
                ),
              );
            },
          ),
        ),

        // Replay Button (Overlay)
        if (_state == DemonstrationState.completed)
          Positioned(
            right: 8,
            bottom: 8,
            child: FadeInAnimation(
              child: IconButton.filledTonal(
                onPressed: _handleReplay,
                icon: const Icon(Icons.replay_rounded, size: 20),
                tooltip: 'Replay Animation',
                style: IconButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DemonstrationPainter extends CustomPainter {
  _DemonstrationPainter({
    required this.demonstration,
    required this.progress,
    required this.color,
  });

  final StepDemonstration demonstration;
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final totalDurationMs = demonstration.strokes.fold(
      0, (sum, s) => sum + s.duration.inMilliseconds + s.delay.inMilliseconds,
    );
    if (totalDurationMs == 0) return;

    final currentMs = progress * totalDurationMs;
    int elapsedMs = 0;

    // Scaling factor for normalized 1000x1000 coordinates
    final scaleX = size.width / 1000;
    final scaleY = size.height / 1000;
    final scale = scaleX < scaleY ? scaleX : scaleY;
    
    // Center the 1000x1000 box
    final offsetX = (size.width - 1000 * scale) / 2;
    final offsetY = (size.height - 1000 * scale) / 2;

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale);

    for (final stroke in demonstration.strokes) {
      final strokeStartMs = elapsedMs + stroke.delay.inMilliseconds;
      final strokeEndMs = strokeStartMs + stroke.duration.inMilliseconds;

      if (currentMs < strokeStartMs) {
        // This stroke and subsequent ones haven't started yet
        break;
      }

      final paint = Paint()
        ..color = color
        ..strokeWidth = stroke.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      final strokeProgress = ((currentMs - strokeStartMs) / stroke.duration.inMilliseconds).clamp(0.0, 1.0);
      
      _drawStroke(canvas, stroke.points, strokeProgress, paint);

      elapsedMs = strokeEndMs;
    }

    canvas.restore();
  }

  void _drawStroke(Canvas canvas, List<double> points, double progress, Paint paint) {
    if (points.length < 4) return;

    final path = Path();
    path.moveTo(points[0], points[1]);

    final numPoints = points.length ~/ 2;
    final pointsToDraw = (numPoints * progress).floor();

    for (int i = 1; i < pointsToDraw; i++) {
      path.lineTo(points[i * 2], points[i * 2 + 1]);
    }

    // Interpolate the last segment for smooth animation
    if (progress < 1.0 && pointsToDraw < numPoints && pointsToDraw > 0) {
      final lastX = points[(pointsToDraw - 1) * 2];
      final lastY = points[(pointsToDraw - 1) * 2 + 1];
      final nextX = points[pointsToDraw * 2];
      final nextY = points[pointsToDraw * 2 + 1];
      
      final remainder = (numPoints * progress) - pointsToDraw;
      final interpX = lastX + (nextX - lastX) * remainder;
      final interpY = lastY + (nextY - lastY) * remainder;
      
      path.lineTo(interpX, interpY);
    } else if (progress >= 1.0) {
       // Just to be sure it's fully closed
       path.lineTo(points[points.length - 2], points[points.length - 1]);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_DemonstrationPainter oldDelegate) =>
      oldDelegate.progress != progress || 
      oldDelegate.demonstration != demonstration ||
      oldDelegate.color != color;
}

/// Simple fade-in helper for the replay button.
class FadeInAnimation extends StatefulWidget {
  const FadeInAnimation({required this.child, super.key});
  final Widget child;

  @override
  State<FadeInAnimation> createState() => _FadeInAnimationState();
}

class _FadeInAnimationState extends State<FadeInAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}
