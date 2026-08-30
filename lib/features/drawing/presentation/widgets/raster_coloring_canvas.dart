import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/coloring_page.dart';

/// Interactive Coloring Canvas for Raster-based artwork (Feature-07D-4-FIX.2B/C).
/// 
/// Optimized version with single-pass fill rendering and memory-safe discovery.
class RasterColoringCanvas extends StatefulWidget {
  const RasterColoringCanvas({
    required this.definition,
    this.pageState,
    required this.onRegionTapped,
    super.key,
  });

  final ColoringPageDefinition definition;
  final ColoringPageState? pageState;
  final ValueChanged<String> onRegionTapped;

  @override
  State<RasterColoringCanvas> createState() => _RasterColoringCanvasState();
}

class _RasterColoringCanvasState extends State<RasterColoringCanvas> {
  ui.Image? _outlineImage;
  
  /// Dilated outline map (1 = boundary, 0 = fillable).
  Uint8List? _collisionMap;
  
  /// Maps every pixel index [y * w + x] to its unique region ID for O(1) hit testing.
  final Map<int, String> _pixelToRegionId = {};

  /// Pre-rendered image containing all user fills.
  ui.Image? _fillLayerImage;
  
  int _imgWidth = 0;
  int _imgHeight = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAsset();
  }

  @override
  void dispose() {
    _fillLayerImage?.dispose();
    super.dispose();
  }

  Future<void> _loadAsset() async {
    if (widget.definition.rasterPath == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    
    try {
      final data = await rootBundle.load(widget.definition.rasterPath!);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      final image = frame.image;
      
      final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (byteData == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      final pixels = byteData.buffer.asUint32List();
      final w = image.width;
      final h = image.height;

      // 1. Build dilated collision map
      final dilated = Uint8List(w * h);
      final rawBoundaries = Uint8List(w * h);
      
      for (int i = 0; i < pixels.length; i++) {
        final int color = pixels[i];
        final int a = (color >> 24) & 0xFF;
        final int r = color & 0xFF;
        final int g = (color >> 8) & 0xFF;
        final int b = (color >> 16) & 0xFF;
        if (a > 50 && (r < 130 && g < 130 && b < 130)) {
          rawBoundaries[i] = 1;
        }
      }

      for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
          if (rawBoundaries[y * w + x] == 1) {
            for (int dy = -1; dy <= 1; dy++) {
              for (int dx = -1; dx <= 1; dx++) {
                final nx = x + dx; final ny = y + dy;
                if (nx >= 0 && nx < w && ny >= 0 && ny < h) dilated[ny * w + nx] = 1;
              }
            }
          }
        }
      }

      if (mounted) {
        setState(() {
          _outlineImage = image;
          _imgWidth = w;
          _imgHeight = h;
          _collisionMap = dilated;
          _isLoading = false;
        });
        await _rebuildFillLayer();
      }
    } catch (e) {
      debugPrint('RasterColoringCanvas: Error loading asset: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// High-performance fill layer reconstruction.
  /// Eliminates memory-intensive drawPoints and Offset object allocation.
  Future<void> _rebuildFillLayer() async {
    final state = widget.pageState;
    if (state == null || _imgWidth == 0 || _collisionMap == null) return;

    final w = _imgWidth;
    final h = _imgHeight;
    final fillPixels = Uint32List(w * h);
    final visited = Uint8List(w * h);
    _pixelToRegionId.clear();

    for (final entry in state.regionColors.entries) {
      if (!entry.key.startsWith('region_')) continue;
      
      final parts = entry.key.split('_');
      final sx = int.tryParse(parts[1]) ?? -1;
      final sy = int.tryParse(parts[2]) ?? -1;
      
      if (sx >= 0 && sx < w && sy >= 0 && sy < h) {
        // ARGB -> ABGR (Little-endian byte order for rawRGBA/rgba8888 on Android/iOS)
        // This ensures the resulting bytes in memory are [R, G, B, A]
        final color = entry.value;
        final a = (color >> 24) & 0xFF;
        final r = (color >> 16) & 0xFF;
        final g = (color >> 8) & 0xFF;
        final b = color & 0xFF;
        final nativeColor = (a << 24) | (b << 16) | (g << 8) | r;

        final Queue<int> queue = Queue()..add(sy * w + sx);
        while (queue.isNotEmpty) {
          final int index = queue.removeFirst();
          if (visited[index] == 1) continue;
          
          final int x = index % w; final int y = index ~/ w;
          if (x < 0 || x >= w || y < 0 || y >= h || _collisionMap![index] == 1) continue;
          
          visited[index] = 1;
          fillPixels[index] = nativeColor;
          _pixelToRegionId[index] = entry.key;

          if (x > 0) queue.add(index - 1);
          if (x < w - 1) queue.add(index + 1);
          if (y > 0) queue.add(index - w);
          if (y < h - 1) queue.add(index + w);
          
          if (queue.length > 500000) break;
        }
      }
    }

    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      Uint8List.view(fillPixels.buffer),
      w,
      h,
      ui.PixelFormat.rgba8888,
      (ui.Image img) => completer.complete(img),
    );
    final img = await completer.future;
    
    if (mounted) {
      setState(() {
        _fillLayerImage?.dispose();
        _fillLayerImage = img;
      });
    }
  }

  @override
  void didUpdateWidget(RasterColoringCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pageState != oldWidget.pageState) {
      _rebuildFillLayer();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Preparing artwork...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    if (_outlineImage == null) {
      return const Center(child: Icon(Icons.broken_image_outlined, size: 64, color: Colors.grey));
    }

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
                painter: _RasterColoringPainter(
                  outline: _outlineImage!,
                  fillLayer: _fillLayerImage,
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
    if (_imgWidth == 0 || _imgHeight == 0) return Offset.zero & canvasSize;

    final double horizontalMargin = canvasSize.width * 0.08;
    final double topMargin = canvasSize.height * 0.06;
    const double bottomMargin = 20.0;

    final double availableWidth = canvasSize.width - (horizontalMargin * 2);
    final double availableHeight = canvasSize.height - topMargin - bottomMargin;

    final Size inputSize = Size(_imgWidth.toDouble(), _imgHeight.toDouble());
    final Size outputSize = Size(availableWidth, availableHeight);
    
    final FittedSizes fitted = applyBoxFit(BoxFit.contain, inputSize, outputSize);
    final Size destSize = fitted.destination;

    final double dx = horizontalMargin + (availableWidth - destSize.width) / 2;
    final double dy = topMargin + (availableHeight - destSize.height) / 2;

    return Rect.fromLTWH(dx, dy, destSize.width, destSize.height);
  }

  void _handleTap(Offset localPosition, Size canvasSize) {
    if (_imgWidth == 0 || _collisionMap == null) return;

    final artworkRect = _getArtworkRect(canvasSize);
    if (!artworkRect.contains(localPosition)) return;

    final double xInArtwork = localPosition.dx - artworkRect.left;
    final double yInArtwork = localPosition.dy - artworkRect.top;
    final double scaleX = _imgWidth / artworkRect.width;
    final double scaleY = _imgHeight / artworkRect.height;

    final int x = (xInArtwork * scaleX).round().clamp(0, _imgWidth - 1);
    final int y = (yInArtwork * scaleY).round().clamp(0, _imgHeight - 1);
    final int tapIndex = y * _imgWidth + x;

    if (_collisionMap![tapIndex] == 1) return;

    String? regionId = _pixelToRegionId[tapIndex];
    if (regionId == null) {
       regionId = 'region_${x}_$y';
    }

    widget.onRegionTapped(regionId);
  }
}

class _RasterColoringPainter extends CustomPainter {
  const _RasterColoringPainter({
    required this.outline,
    this.fillLayer,
    required this.artworkRect,
  });

  final ui.Image outline;
  final ui.Image? fillLayer;
  final Rect artworkRect;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);

    if (fillLayer != null) {
      paintImage(
        canvas: canvas,
        rect: artworkRect,
        image: fillLayer!,
        fit: BoxFit.fill,
        filterQuality: FilterQuality.none,
      );
    }

    paintImage(
      canvas: canvas,
      rect: artworkRect,
      image: outline,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.high,
    );
  }

  @override
  bool shouldRepaint(_RasterColoringPainter oldDelegate) {
    return oldDelegate.fillLayer != fillLayer || oldDelegate.artworkRect != artworkRect;
  }
}
