import 'package:flutter/material.dart';
import '../../../../kds/kds.dart';

/// A lightweight freehand drawing canvas for lesson practice (Phase 8B-6).
class PracticeCanvas extends StatefulWidget {
  const PracticeCanvas({
    super.key,
    this.strokeColor,
    this.strokeWidth = 6.0,
    this.onDrawingChanged,
    this.initialStrokes,
  });

  final Color? strokeColor;
  final double strokeWidth;
  final VoidCallback? onDrawingChanged;
  final List<List<double>>? initialStrokes;

  @override
  State<PracticeCanvas> createState() => PracticeCanvasState();
}

class PracticeCanvasState extends State<PracticeCanvas> {
  final List<List<Offset>> _strokes = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialStrokes != null) {
      for (final stroke in widget.initialStrokes!) {
        final List<Offset> points = [];
        for (int i = 0; i < stroke.length; i += 2) {
          points.add(Offset(stroke[i], stroke[i + 1]));
        }
        if (points.isNotEmpty) {
          _strokes.add(points);
        }
      }
    }
  }

  void clear() {
    setState(() {
      _strokes.clear();
    });
    widget.onDrawingChanged?.call();
  }

  void loadStrokes(List<List<double>>? initialStrokes) {
    setState(() {
      _strokes.clear();
      if (initialStrokes != null) {
        for (final stroke in initialStrokes) {
          final List<Offset> points = [];
          for (int i = 0; i < stroke.length; i += 2) {
            points.add(Offset(stroke[i], stroke[i + 1]));
          }
          if (points.isNotEmpty) {
            _strokes.add(points);
          }
        }
      }
    });
  }

  bool get isEmpty => _strokes.isEmpty;

  List<List<double>> getStrokes() {
    return _strokes.map((stroke) {
      return stroke.expand((o) => [o.dx, o.dy]).toList();
    }).toList();
  }

  void _handleDragStart(DragStartDetails details) {
    setState(() {
      _strokes.add([details.localPosition]);
    });
    widget.onDrawingChanged?.call();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    setState(() {
      if (_strokes.isNotEmpty) {
        _strokes.last.add(details.localPosition);
      }
    });
    widget.onDrawingChanged?.call();
  }

  void _handleDragEnd(DragEndDetails details) {
    widget.onDrawingChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final drawColor = widget.strokeColor ?? colorScheme.primary;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (details) {
        setState(() {
          _strokes.add([details.localPosition]);
        });
        widget.onDrawingChanged?.call();
      },
      // Use vertical and horizontal drag to prevent parent scroll
      onVerticalDragStart: _handleDragStart,
      onVerticalDragUpdate: _handleDragUpdate,
      onVerticalDragEnd: _handleDragEnd,
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _PracticePainter(
            strokes: List<List<Offset>>.from(_strokes.map((s) => List<Offset>.from(s))),
            color: drawColor,
            strokeWidth: widget.strokeWidth,
          ),
        ),
      ),
    );
  }
}

class _PracticePainter extends CustomPainter {
  const _PracticePainter({
    required this.strokes,
    required this.color,
    required this.strokeWidth,
  });

  final List<List<Offset>> strokes;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      
      if (stroke.length == 1) {
        // Draw a dot for single taps
        canvas.drawCircle(stroke.first, strokeWidth / 2, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke; // Reset style for next strokes
      } else {
        final path = Path();
        path.moveTo(stroke.first.dx, stroke.first.dy);
        
        for (int i = 1; i < stroke.length; i++) {
          path.lineTo(stroke[i].dx, stroke[i].dy);
        }
        
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_PracticePainter oldDelegate) {
    return true;
  }
}
