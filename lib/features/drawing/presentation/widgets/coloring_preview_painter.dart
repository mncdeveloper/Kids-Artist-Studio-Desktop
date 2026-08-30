import 'package:flutter/material.dart';
import '../../domain/entities/coloring_page.dart';

/// Renders a preview of coloring page regions from geometry commands.
class ColoringPreviewPainter extends CustomPainter {
  const ColoringPreviewPainter({
    required this.regions,
    this.regionColors,
    this.strokeWidth = 1.5,
  });

  final List<ColoringRegion> regions;
  final Map<String, int>? regionColors;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    for (final region in regions) {
      final path = _buildPath(region, size);
      
      // 1. Fill (if color is provided or default exists)
      final fillColor = regionColors?[region.id] ?? region.defaultColor;
      canvas.drawPath(
        path, 
        Paint()..color = Color(fillColor)..style = PaintingStyle.fill,
      );

      // 2. Outline
      canvas.drawPath(
        path, 
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  Path _buildPath(ColoringRegion region, Size size) {
    final path = Path();
    for (final command in region.commands) {
      final points = command.points;
      switch (command.type) {
        case GeometryCommandType.moveTo:
          path.moveTo(points[0] * size.width, points[1] * size.height);
          break;
        case GeometryCommandType.lineTo:
          path.lineTo(points[0] * size.width, points[1] * size.height);
          break;
        case GeometryCommandType.quadraticBezierTo:
          path.quadraticBezierTo(
            points[0] * size.width, points[1] * size.height,
            points[2] * size.width, points[3] * size.height,
          );
          break;
        case GeometryCommandType.cubicBezierTo:
          path.cubicTo(
            points[0] * size.width, points[1] * size.height,
            points[2] * size.width, points[3] * size.height,
            points[4] * size.width, points[5] * size.height,
          );
          break;
        case GeometryCommandType.close:
          path.close();
          break;
      }
    }
    return path;
  }

  @override
  bool shouldRepaint(ColoringPreviewPainter oldDelegate) {
    return oldDelegate.regions != regions || oldDelegate.regionColors != regionColors;
  }
}
