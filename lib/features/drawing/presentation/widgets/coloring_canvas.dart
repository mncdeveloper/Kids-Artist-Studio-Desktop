import 'package:flutter/material.dart';
import '../../domain/entities/coloring_page.dart';

/// Interactive Coloring Canvas (Feature-07D-3).
/// 
/// Handles vector rendering and region-based hit testing.
class ColoringCanvas extends StatelessWidget {
  const ColoringCanvas({
    required this.definition,
    this.pageState,
    required this.onRegionTapped,
    super.key,
  });

  final ColoringPageDefinition definition;
  final ColoringPageState? pageState;
  final ValueChanged<String> onRegionTapped;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final artworkRect = _getArtworkRect(size);
        
        return GestureDetector(
          onTapUp: (details) => _handleTap(details.localPosition, size),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: CustomPaint(
                size: size,
                painter: ColoringPainter(
                  regions: definition.regions,
                  regionColors: pageState?.regionColors,
                  artworkRect: artworkRect,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Rect _getArtworkRect(Size canvasSize) {
    // Phase 7D-4-FIX.2D: Add breathing room (margins)
    final double horizontalMargin = canvasSize.width * 0.08;
    final double topMargin = canvasSize.height * 0.06;
    const double bottomMargin = 20.0;

    final double availableWidth = canvasSize.width - (horizontalMargin * 2);
    final double availableHeight = canvasSize.height - topMargin - bottomMargin;

    // Vector art is defined in 1.0 x 1.0 normalized coordinates
    const Size inputSize = Size(1.0, 1.0);
    final Size outputSize = Size(availableWidth, availableHeight);
    
    final FittedSizes fitted = applyBoxFit(BoxFit.contain, inputSize, outputSize);
    final Size destSize = fitted.destination;

    final double dx = horizontalMargin + (availableWidth - destSize.width) / 2;
    final double dy = topMargin + (availableHeight - destSize.height) / 2;

    return Rect.fromLTWH(dx, dy, destSize.width, destSize.height);
  }

  void _handleTap(Offset localPosition, Size canvasSize) {
    final artworkRect = _getArtworkRect(canvasSize);
    if (!artworkRect.contains(localPosition)) return;

    // Map tap to 0.0-1.0 space
    final double nx = (localPosition.dx - artworkRect.left) / artworkRect.width;
    final double ny = (localPosition.dy - artworkRect.top) / artworkRect.height;
    final normalizedTap = Offset(nx, ny);

    // Iterate regions in reverse order (topmost first) to find the hit
    for (final region in definition.regions.reversed) {
      final path = _buildPath(region, const Size(1.0, 1.0));
      if (path.contains(normalizedTap)) {
        onRegionTapped(region.id);
        return;
      }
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
}

class ColoringPainter extends CustomPainter {
  const ColoringPainter({
    required this.regions,
    this.regionColors,
    required this.artworkRect,
  });

  final List<ColoringRegion> regions;
  final Map<String, int>? regionColors;
  final Rect artworkRect;

  @override
  void paint(Canvas canvas, Size size) {
    for (final region in regions) {
      final path = buildPath(region, artworkRect.size);
      
      // Shift path to centered position
      final shiftedPath = path.shift(artworkRect.topLeft);

      // 1. Fill
      final fillColor = regionColors?[region.id] ?? region.defaultColor;
      canvas.drawPath(
        shiftedPath, 
        Paint()..color = Color(fillColor)..style = PaintingStyle.fill,
      );

      // 2. Outline (Draw second to ensure it stays on top)
      canvas.drawPath(
        shiftedPath, 
        Paint()
          ..color = const Color(0xFF2D3436) // Dark gray-black outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  static Path buildPath(ColoringRegion region, Size size) {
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
  bool shouldRepaint(ColoringPainter oldDelegate) {
    return oldDelegate.regions != regions || oldDelegate.regionColors != regionColors;
  }
}
