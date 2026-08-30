import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers/repository_providers.dart';
import '../../application/state/coloring_state.dart';
import '../../../gallery/domain/entities/gallery_item.dart';
import '../../../gallery/presentation/controllers/gallery_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/coloring_page.dart';
import '../../domain/entities/coloring_page_library.dart';
import '../../domain/repositories/drawing_repository.dart';
import '../widgets/coloring_canvas.dart';

/// Controller for the Interactive Coloring Engine (Feature-07D-3).
/// 
/// Optimized with Release 1 Blocker Fixes:
/// - Memory-safe flood fill discovery.
/// - High-performance thumbnail generation.
class ColoringController extends FamilyNotifier<ColoringState, String> {
  static const String _idPrefix = 'coloring_art_';
  bool _isDisposed = false;

  @override
  ColoringState build(String arg) {
    _isDisposed = false;
    ref.onDispose(() => _isDisposed = true);
    Future.microtask(() => _initialize(arg));
    return const ColoringState(isLoading: true);
  }

  DrawingRepository get _repository => ref.read(RepositoryProviders.drawingRepository);

  Future<void> _initialize(String pageId) async {
    final definition = ColoringPageLibrary.findById(pageId);
    if (definition == null) {
      if (!_isDisposed) state = state.copyWith(isLoading: false);
      return;
    }

    final artworkId = '$_idPrefix$pageId';
    CanvasDrawing? drawing;

    try {
      drawing = await _repository.loadStrokes(artworkId);
    } catch (_) {
      drawing = CanvasDrawing(
        artworkId: artworkId,
        updatedAt: DateTime.now(),
        coloringPageState: ColoringPageState(
          pageId: pageId,
          regionColors: const {},
        ),
      );
    }

    if (!_isDisposed) {
      state = state.copyWith(
        definition: definition,
        drawing: drawing,
        isLoading: false,
        undoStack: [drawing.coloringPageState!],
      );
    }
  }

  void setSelectedColor(int color) {
    state = state.copyWith(selectedColor: color);
  }

  void setCustomColor(int color) {
    state = state.copyWith(
      customColor: color,
      selectedColor: color,
    );
  }

  void fillRegion(String regionId) {
    final currentDrawing = state.drawing;
    final currentState = currentDrawing?.coloringPageState;
    if (currentDrawing == null || currentState == null) return;

    if (currentState.regionColors[regionId] == state.selectedColor) return;

    final newColors = Map<String, int>.from(currentState.regionColors);
    newColors[regionId] = state.selectedColor;

    final newState = currentState.copyWith(
      regionColors: newColors,
      updatedAt: DateTime.now(),
    );

    final newDrawing = currentDrawing.copyWith(
      coloringPageState: newState,
      updatedAt: DateTime.now(),
    );

    state = state.copyWith(
      drawing: newDrawing,
      undoStack: List<ColoringPageState>.from(state.undoStack)..add(newState),
      redoStack: const [],
    );

    _checkCompletion(newState);
    _autoSave();
  }

  void undo() {
    if (state.undoStack.length <= 1) return;

    final newUndo = List<ColoringPageState>.from(state.undoStack);
    final current = newUndo.removeLast();
    final previous = newUndo.last;

    state = state.copyWith(
      drawing: state.drawing?.copyWith(coloringPageState: previous, updatedAt: DateTime.now()),
      undoStack: newUndo,
      redoStack: List<ColoringPageState>.from(state.redoStack)..add(current),
    );
    _autoSave();
  }

  void redo() {
    if (state.redoStack.isEmpty) return;

    final newRedo = List<ColoringPageState>.from(state.redoStack);
    final next = newRedo.removeLast();

    state = state.copyWith(
      drawing: state.drawing?.copyWith(coloringPageState: next, updatedAt: DateTime.now()),
      undoStack: List<ColoringPageState>.from(state.undoStack)..add(next),
      redoStack: newRedo,
    );
    _autoSave();
  }

  void reset() {
    final currentDrawing = state.drawing;
    if (currentDrawing == null) return;

    final newState = ColoringPageState(
      pageId: currentDrawing.coloringPageState!.pageId,
      regionColors: const {},
      updatedAt: DateTime.now(),
    );

    state = state.copyWith(
      drawing: currentDrawing.copyWith(coloringPageState: newState, updatedAt: DateTime.now()),
      undoStack: [newState],
      redoStack: const [],
      showCompletion: false,
    );
    _autoSave();
  }

  Future<void> save() async {
    final drawing = state.drawing;
    final definition = state.definition;
    if (drawing == null || definition == null || _isDisposed) return;

    state = state.copyWith(isSaving: true);
    try {
      if (_isDisposed) return;
      final repo = ref.read(RepositoryProviders.drawingRepository);
      await repo.saveStrokes(drawing);

      String thumbnail = await _generateThumbnail(drawing.coloringPageState!);

      if (_isDisposed) return;
      final galleryRepo = ref.read(RepositoryProviders.galleryRepository);
      try {
        final existing = await galleryRepo.getItemById(drawing.artworkId);
        await galleryRepo.updateItem(GalleryItem(
          artworkId: drawing.artworkId,
          title: existing.title,
          thumbnailPath: thumbnail.isNotEmpty ? thumbnail : existing.thumbnailPath,
          updatedAt: DateTime.now(),
        ));
      } catch (_) {
        await galleryRepo.addItem(GalleryItem(
          artworkId: drawing.artworkId,
          title: 'My ${definition.displayName}',
          thumbnailPath: thumbnail,
          updatedAt: DateTime.now(),
        ));
      }

      if (!_isDisposed && ref.exists(galleryControllerProvider)) {
        unawaited(ref.read(galleryControllerProvider.notifier).refresh());
      }
      
      // Trigger for Rate Us eligibility
      ref.read(settingsControllerProvider.notifier).incrementInteractionCount();
    } finally {
      if (!_isDisposed) state = state.copyWith(isSaving: false);
    }
  }

  Future<String> _generateThumbnail(ColoringPageState pageState) async {
    try {
      const size = ui.Size(1024, 1024);
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawRect(ui.Offset.zero & size, Paint()..color = Colors.white);

      final def = state.definition!;
      final rect = ui.Rect.fromLTWH(50, 50, 924, 924);

      if (def.rasterPath != null) {
        final data = await rootBundle.load(def.rasterPath!);
        final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
        final frame = await codec.getNextFrame();
        final outline = frame.image;
        final w = outline.width; final h = outline.height;

        final byteData = await outline.toByteData(format: ui.ImageByteFormat.rawRgba);
        if (byteData != null) {
          final pixels = byteData.buffer.asUint32List();
          final dilated = Uint8List(w * h); final rawBoundaries = Uint8List(w * h);
          for (int i = 0; i < pixels.length; i++) {
            final int color = pixels[i];
            if (((color >> 24) & 0xFF) > 50 && (color & 0xFF) < 130) rawBoundaries[i] = 1;
          }
          for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
              if (rawBoundaries[y * w + x] == 1) {
                for (int dy = -1; dy <= 1; dy++) {
                  for (int dx = -1; dx <= 1; dx++) {
                    final nx = x + dx, ny = y + dy;
                    if (nx >= 0 && nx < w && ny >= 0 && ny < h) dilated[ny * w + nx] = 1;
                  }
                }
              }
            }
          }

          final fillPixels = Uint32List(w * h); final visited = Uint8List(w * h);
          for (final entry in pageState.regionColors.entries) {
            if (!entry.key.startsWith('region_')) continue;
            final parts = entry.key.split('_');
            final sx = int.tryParse(parts[1]) ?? -1, sy = int.tryParse(parts[2]) ?? -1;
            if (sx >= 0) {
              // ARGB -> ABGR (Little-endian byte order for rawRGBA/rgba8888)
              // This ensures the resulting bytes in memory are [R, G, B, A]
              final color = entry.value;
              final a = (color >> 24) & 0xFF;
              final r = (color >> 16) & 0xFF;
              final g = (color >> 8) & 0xFF;
              final b = color & 0xFF;
              final nativeColor = (a << 24) | (b << 16) | (g << 8) | r;
              _fillPixelsHeadless(sx, sy, w, h, dilated, visited, fillPixels, nativeColor);
            }
          }

          final completer = Completer<ui.Image>();
          ui.decodeImageFromPixels(Uint8List.view(fillPixels.buffer), w, h, ui.PixelFormat.rgba8888, (ui.Image img) => completer.complete(img));
          final fillLayer = await completer.future;
          paintImage(canvas: canvas, rect: rect, image: fillLayer, fit: BoxFit.fill, filterQuality: FilterQuality.none);
          fillLayer.dispose();
        }
        paintImage(canvas: canvas, rect: rect, image: outline, fit: BoxFit.fill, filterQuality: FilterQuality.high);
        outline.dispose();
      } else {
        ColoringPainter(regions: def.regions, regionColors: pageState.regionColors, artworkRect: rect).paint(canvas, size);
      }

      final picture = recorder.endRecording();
      final image = await picture.toImage(size.width.toInt(), size.height.toInt());
      final byteDataFinal = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (byteDataFinal == null) return '';
      return 'data:image/png;base64,${base64Encode(byteDataFinal.buffer.asUint8List())}';
    } catch (e) {
      debugPrint('ColoringController: Thumbnail failed: $e');
      return '';
    }
  }

  void _fillPixelsHeadless(int startX, int startY, int w, int h, Uint8List collisionMap, Uint8List visited, Uint32List fillPixels, int color) {
    final Queue<int> queue = Queue()..add(startY * w + startX);
    while (queue.isNotEmpty) {
      final int index = queue.removeFirst();
      if (visited[index] == 1) continue;
      final int x = index % w, y = index ~/ w;
      if (x < 0 || x >= w || y < 0 || y >= h || collisionMap[index] == 1) continue;
      visited[index] = 1; fillPixels[index] = color;
      if (x > 0) queue.add(index - 1);
      if (x < w - 1) queue.add(index + 1);
      if (y > 0) queue.add(index - w);
      if (y < h - 1) queue.add(index + w);
    }
  }

  void _autoSave() { unawaited(save()); }

  void _checkCompletion(ColoringPageState pageState) {
    final def = state.definition; if (def == null) return;
    if (pageState.regionColors.keys.length == def.regions.length && !state.showCompletion) {
      state = state.copyWith(showCompletion: true);
    }
  }

  void dismissCompletion() { state = state.copyWith(showCompletion: false); }
}

final coloringControllerProvider = NotifierProvider.family<ColoringController, ColoringState, String>(ColoringController.new);

extension on CanvasDrawing {
  CanvasDrawing copyWith({ColoringPageState? coloringPageState, DateTime? updatedAt}) {
    return CanvasDrawing(artworkId: artworkId, sourceArtworkId: sourceArtworkId, updatedAt: updatedAt ?? this.updatedAt, elements: elements, backgroundId: backgroundId, coloringPageState: coloringPageState ?? this.coloringPageState);
  }
}
