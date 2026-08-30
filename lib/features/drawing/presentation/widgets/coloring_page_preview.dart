import 'package:flutter/material.dart';
import '../../domain/entities/coloring_page.dart';
import 'coloring_preview_painter.dart';

/// Unified widget for displaying a coloring page preview (Vector or Raster).
class ColoringPagePreview extends StatelessWidget {
  const ColoringPagePreview({
    required this.definition,
    this.regionColors,
    this.strokeWidth = 1.5,
    this.isThumbnail = false,
    super.key,
  });

  final ColoringPageDefinition definition;
  final Map<String, int>? regionColors;
  final double strokeWidth;
  
  /// Whether to use the small thumbnail version for raster images.
  final bool isThumbnail;

  @override
  Widget build(BuildContext context) {
    if (definition.rasterPath != null) {
      final String path;
      if (isThumbnail) {
        path = definition.rasterPath!.replaceFirst('BGImageHardLarge/BGImageHard_', 'BGImageHardSmall/BGImageHardSmall_');
      } else {
        path = definition.rasterPath!;
      }

      return Image.asset(
        path,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('ColoringPagePreview error loading: $path - $error');
          return const Center(
            child: Icon(Icons.broken_image_outlined, color: Colors.grey),
          );
        },
      );
    }

    return CustomPaint(
      painter: ColoringPreviewPainter(
        regions: definition.regions,
        regionColors: regionColors,
        strokeWidth: strokeWidth,
      ),
    );
  }
}
