import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../../../app/providers/repository_providers.dart';
import '../../../../app/providers/service_providers.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../shared/models/view_state.dart';
import '../../../gallery/domain/entities/gallery_item.dart';
import '../../../gallery/presentation/controllers/gallery_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../application/state/drawing_state.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/background_library.dart';
import '../../domain/entities/stamp_library.dart';
import '../../domain/entities/sticker_library.dart';
import '../../domain/repositories/drawing_repository.dart';

/// Analytics event names for the Drawing feature (Feature-03).
abstract final class DrawingAnalyticsEvents {
  static const String drawingStarted = 'drawing_started';
  static const String drawingSaved = 'drawing_saved';
  static const String drawingUpdated = 'drawing_updated';
  static const String drawingUndo = 'drawing_undo';
  static const String drawingRedo = 'drawing_redo';
  static const String drawingCleared = 'drawing_cleared';
  static const String drawingColorChanged = 'drawing_color_changed';
  static const String drawingBrushSizeChanged = 'drawing_brush_size_changed';
  static const String drawingBrushTypeChanged = 'drawing_brush_type_changed';
  static const String shapeCreated = 'shape_created';
  static const String stampSelected = 'stamp_selected';
  static const String stampPlaced = 'stamp_placed';
  static const String stickerSelected = 'sticker_selected';
  static const String stickerPlaced = 'sticker_placed';
  static const String backgroundChanged = 'background_changed';
  static const String fillApplied = 'fill_applied';
  static const String textAdded = 'text_added';
  static const String textUpdated = 'text_updated';
  static const String stickerDuplicated = 'sticker_duplicated';
  static const String stickerDeleted = 'sticker_deleted';
}

/// Controller for the Drawing Workspace (Feature-03).
class DrawingController extends Notifier<DrawingState> {
  Timer? _autoSaveTimer;
  bool _isDisposed = false;
  static const _uuid = Uuid();
  static const _prefBrushType = 'selected_brush_type';
  static const _prefFavorites = 'favorite_sticker_ids';
  static const _prefRecents = 'recent_sticker_ids';

  @override
  DrawingState build() {
    _isDisposed = false;
    ref.onDispose(() {
      _autoSaveTimer?.cancel();
      _isDisposed = true;
    });
    _loadPreferences();
    return DrawingState.initial();
  }

  Future<void> _loadPreferences() async {
    if (_isDisposed) return;
    final repo = ref.read(RepositoryProviders.drawingRepository);
    final brushTypeStr = await repo.getPreference(_prefBrushType);
    final favoritesStr = await repo.getPreference(_prefFavorites);
    final recentsStr = await repo.getPreference(_prefRecents);

    if (_isDisposed) return;

    BrushType? brushType;
    if (brushTypeStr != null) {
      brushType = BrushType.values.firstWhere((e) => e.name == brushTypeStr, orElse: () => BrushType.pencil);
    }

    Set<String>? favorites;
    if (favoritesStr != null) {
      try { final ids = jsonDecode(favoritesStr) as List<dynamic>; favorites = ids.cast<String>().toSet(); } catch (_) {}
    }

    List<String>? recents;
    if (recentsStr != null) {
      try { final ids = jsonDecode(recentsStr) as List<dynamic>; recents = ids.cast<String>().toList(); } catch (_) {}
    }

    state = state.copyWith(selectedBrushType: brushType, favoriteStickerIds: favorites, recentStickerIds: recents, isLoading: false);
  }

  DrawingRepository get _repository => ref.read(RepositoryProviders.drawingRepository);
  AnalyticsService get _analytics => ref.read(ServiceProviders.analyticsService);

  void createNewDrawing(String artworkId, {String? originalArtworkId, DrawingNavigationOrigin origin = DrawingNavigationOrigin.studio}) {
    final canvas = CanvasDrawing(artworkId: artworkId, sourceArtworkId: originalArtworkId, updatedAt: DateTime.now(), elements: const [], backgroundId: 'bg_white');
    state = state.copyWith(canvas: canvas, originalArtworkId: originalArtworkId, clearOriginalId: originalArtworkId == null, title: 'Draw', mode: DrawingMode.newDrawing, navigationOrigin: origin, isDirty: false, undoStack: [canvas], redoStack: const [], isLoading: false, selectedBackgroundId: 'bg_white');
    unawaited(_track(DrawingAnalyticsEvents.drawingStarted, {'artwork_id': artworkId}));
  }

  void startNewSession({DrawingNavigationOrigin origin = DrawingNavigationOrigin.studio}) { createNewDrawing(DrawingRepository.globalDraftId, origin: origin); }

  Future<void> loadDrawing([String? artworkId, DrawingNavigationOrigin origin = DrawingNavigationOrigin.studio]) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await ViewState.guard<CanvasDrawing>(() async {
      if (artworkId == null || artworkId == DrawingRepository.globalDraftId) {
        return await _repository.loadDraft(DrawingRepository.globalDraftId);
      }
      return await _repository.loadStrokes(artworkId);
    });
    if (result.hasData) {
      final canvas = result.dataOrNull!; final isGlobalDraft = artworkId == null || artworkId == DrawingRepository.globalDraftId;
      final originalId = isGlobalDraft ? canvas.sourceArtworkId : artworkId;
      String displayTitle = 'Draw'; DrawingMode mode = DrawingMode.newDrawing;
      if (originalId != null && originalId != DrawingRepository.globalDraftId) {
        try { final galleryRepo = ref.read(RepositoryProviders.galleryRepository); final item = await galleryRepo.getItemById(originalId); displayTitle = item.title; mode = DrawingMode.editExisting; } catch (_) {}
      }
      state = state.copyWith(canvas: canvas, originalArtworkId: originalId, title: displayTitle, mode: mode, navigationOrigin: origin, isDirty: false, undoStack: [canvas], redoStack: const [], selectedBackgroundId: canvas.backgroundId, isLoading: false);
    } else if (result is ViewFailure<CanvasDrawing>) {
      final failure = result.failure; if (failure is NotFoundFailure) {
        state = state.copyWith(isLoading: false); if (artworkId == null || artworkId == DrawingRepository.globalDraftId) createNewDrawing(DrawingRepository.globalDraftId, origin: origin);
      } else state = state.copyWith(isLoading: false, error: failure);
    }
  }

  void addStroke(StrokeElement stroke) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final newElements = List<DrawingElement>.from(currentCanvas.elements)..add(stroke);
    _updateElements(newElements); _scheduleAutoSave();
  }

  void updateActiveShape(Offset start, Offset end) {
    state = state.copyWith(activeShape: ShapeElement(id: 'preview', type: state.selectedShape, color: state.selectedColor, size: state.selectedSize, startX: start.dx, startY: start.dy, endX: end.dx, endY: end.dy));
  }

  void commitShape() {
    final active = state.activeShape; final currentCanvas = state.canvas; if (active == null || currentCanvas == null) return;
    final shape = ShapeElement(id: _uuid.v4(), type: active.type, color: active.color, size: active.size, startX: active.startX, startY: active.startY, endX: active.endX, endY: active.endY);
    _updateElements(List<DrawingElement>.from(currentCanvas.elements)..add(shape));
    state = state.copyWith(clearActiveShape: true); _scheduleAutoSave();
    unawaited(_track(DrawingAnalyticsEvents.shapeCreated, {'shape_type': shape.type.name}));
  }

  void undo() {
    if (state.undoStack.length <= 1) return;
    final newUndoStack = List<CanvasDrawing>.from(state.undoStack); final current = newUndoStack.removeLast();
    final newRedoStack = List<CanvasDrawing>.from(state.redoStack)..add(current); final previous = newUndoStack.last;
    state = state.copyWith(canvas: previous, undoStack: newUndoStack, redoStack: newRedoStack, selectedBackgroundId: previous.backgroundId, isDirty: state.isDirty ? null : true, isToolPanelExpanded: false);
    _scheduleAutoSave(); unawaited(_track(DrawingAnalyticsEvents.drawingUndo));
  }

  void redo() {
    if (state.redoStack.isEmpty) return;
    final newRedoStack = List<CanvasDrawing>.from(state.redoStack); final next = newRedoStack.removeLast();
    final newUndoStack = List<CanvasDrawing>.from(state.undoStack)..add(next);
    state = state.copyWith(canvas: next, undoStack: newUndoStack, redoStack: newRedoStack, selectedBackgroundId: next.backgroundId, isDirty: state.isDirty ? null : true, isToolPanelExpanded: false);
    _scheduleAutoSave(); unawaited(_track(DrawingAnalyticsEvents.drawingRedo));
  }

  void clearCanvas() {
    _updateElements(const []); unawaited(_repository.deleteDraft(DrawingRepository.globalDraftId));
    _scheduleAutoSave(); unawaited(_track(DrawingAnalyticsEvents.drawingCleared));
  }

  void setColor(int color) {
    state = state.copyWith(selectedColor: color);
    if (state.selectedElementId != null) {
      _updateSelectedTextTransient((e) => TextElement(id: e.id, color: color, size: e.size, text: e.text, x: e.x, y: e.y, fontFamily: e.fontFamily, isBold: e.isBold, textAlign: e.textAlign, scale: e.scale, rotation: e.rotation));
    }
    unawaited(_track(DrawingAnalyticsEvents.drawingColorChanged, {'color': color.toRadixString(16)}));
  }

  void setCustomColor(int color) { 
    state = state.copyWith(customColor: color, selectedColor: color); 
    unawaited(_track(DrawingAnalyticsEvents.drawingColorChanged, {'color': color.toRadixString(16)}));
  }
  void setSize(double size) { 
    state = state.copyWith(selectedSize: size); 
    unawaited(_track(DrawingAnalyticsEvents.drawingBrushSizeChanged, {'size': size}));
  }
  void setBrushType(BrushType type) { 
    state = state.copyWith(selectedBrushType: type); 
    unawaited(_repository.putPreference(_prefBrushType, type.name)); 
    unawaited(_track(DrawingAnalyticsEvents.drawingBrushTypeChanged, {'brush_type': type.name}));
  }

  void setTool(DrawingTool tool) { if (state.editingTextId != null) finalizeText(); state = state.copyWith(selectedTool: tool, isToolPanelExpanded: true); if (tool == DrawingTool.text) _startTextCreation(); }

  void _startTextCreation() {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    if (state.selectedElementId != null) {
      final selected = currentCanvas.elements.cast<DrawingElement?>().firstWhere((e) => e?.id == state.selectedElementId, orElse: () => null);
      if (selected is TextElement) { state = state.copyWith(editingTextId: state.selectedElementId); return; }
    }
    final id = _uuid.v4(); final element = TextElement(id: id, color: state.selectedColor, size: state.selectedFontSize, text: '', x: 180, y: 300, fontFamily: state.selectedFontFamily, isBold: state.isBold, textAlign: state.selectedTextAlign);
    _updateElements(List<DrawingElement>.from(currentCanvas.elements)..add(element));
    state = state.copyWith(selectedElementId: id, editingTextId: id);
  }

  void finalizeText() {
    final editingId = state.editingTextId; final canvas = state.canvas;
    if (editingId == null || canvas == null) { state = state.copyWith(clearEditingTextId: true, isToolPanelExpanded: false); return; }
    final element = canvas.elements.cast<DrawingElement?>().firstWhere((e) => e?.id == editingId, orElse: () => null);
    if (element is TextElement && element.text.trim().isEmpty) {
      _updateElements(canvas.elements.where((e) => e.id != editingId).toList());
      state = state.copyWith(selectedElementId: null, clearEditingTextId: true, clearSelection: true, isToolPanelExpanded: false);
    } else {
      _pushToStack(canvas); state = state.copyWith(clearEditingTextId: true, isToolPanelExpanded: false);
    }
    _scheduleAutoSave();
  }

  void updateText(String id, String text) {
    final canvas = state.canvas; if (canvas == null) return;
    final newElements = canvas.elements.map((e) { if (e.id == id && e is TextElement) return TextElement(id: e.id, color: e.color, size: e.size, text: text, x: e.x, y: e.y, fontFamily: e.fontFamily, isBold: e.isBold, textAlign: e.textAlign, scale: e.scale, rotation: e.rotation); return e; }).toList();
    state = state.copyWith(canvas: canvas.copyWithElements(newElements)); _scheduleAutoSave();
  }

  void setTextFontFamily(String family) { state = state.copyWith(selectedFontFamily: family); _updateSelectedTextTransient((e) => TextElement(id: e.id, color: e.color, size: e.size, text: e.text, x: e.x, y: e.y, fontFamily: family, isBold: e.isBold, textAlign: e.textAlign, scale: e.scale, rotation: e.rotation)); }
  void setTextFontSize(double size) { state = state.copyWith(selectedFontSize: size); _updateSelectedTextTransient((e) => TextElement(id: e.id, color: e.color, size: size, text: e.text, x: e.x, y: e.y, fontFamily: e.fontFamily, isBold: e.isBold, textAlign: e.textAlign, scale: e.scale, rotation: e.rotation)); }
  void setTextAlign(String align) { state = state.copyWith(selectedTextAlign: align); _updateSelectedTextTransient((e) => TextElement(id: e.id, color: e.color, size: e.size, text: e.text, x: e.x, y: e.y, fontFamily: e.fontFamily, isBold: e.isBold, textAlign: align, scale: e.scale, rotation: e.rotation)); }
  void toggleTextBold() { final newValue = !state.isBold; state = state.copyWith(isBold: newValue); _updateSelectedTextTransient((e) => TextElement(id: e.id, color: e.color, size: e.size, text: e.text, x: e.x, y: e.y, fontFamily: e.fontFamily, isBold: newValue, textAlign: e.textAlign, scale: e.scale, rotation: e.rotation)); }

  void _updateSelectedTextTransient(TextElement Function(TextElement) updater) {
    final selectedId = state.selectedElementId; final canvas = state.canvas; if (selectedId == null || canvas == null) return;
    final newElements = canvas.elements.map((e) { if (e.id == selectedId && e is TextElement) return updater(e); return e; }).toList();
    if (state.editingTextId != null) state = state.copyWith(canvas: canvas.copyWithElements(newElements));
    else _updateElements(newElements);
    _scheduleAutoSave();
  }

  void toggleToolPanel() { state = state.copyWith(isToolPanelExpanded: !state.isToolPanelExpanded); }
  void collapseToolPanel() { if (state.isToolPanelExpanded) state = state.copyWith(isToolPanelExpanded: false); }
  void setShape(ShapeType type) { state = state.copyWith(selectedShape: type); }
  void setStamp(StampType type) { state = state.copyWith(selectedStamp: type); }

  void addStamp(Offset position) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final stamp = StampElement(id: _uuid.v4(), color: state.selectedColor, size: 80.0, stampType: state.selectedStamp, x: position.dx, y: position.dy);
    _updateElements(List<DrawingElement>.from(currentCanvas.elements)..add(stamp)); _scheduleAutoSave();
  }

  void setSticker(String stickerId) { state = state.copyWith(selectedStickerId: stickerId); _updateRecentStickers(stickerId); }
  void setStickerPack(String packId) { state = state.copyWith(selectedStickerPackId: packId); }

  void addSticker(Offset position) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final sticker = StickerElement(id: _uuid.v4(), color: state.selectedColor, size: 80.0, stickerId: state.selectedStickerId, x: position.dx, y: position.dy, scale: 1.0, rotation: 0.0);
    _updateElements(List<DrawingElement>.from(currentCanvas.elements)..add(sticker));
    _scheduleAutoSave(); _updateRecentStickers(sticker.stickerId);
  }

  void toggleFavorite(String stickerId) {
    final newFavorites = Set<String>.from(state.favoriteStickerIds); if (newFavorites.contains(stickerId)) newFavorites.remove(stickerId); else newFavorites.add(stickerId);
    state = state.copyWith(favoriteStickerIds: newFavorites); unawaited(_repository.putPreference(_prefFavorites, jsonEncode(newFavorites.toList())));
  }

  void setBackground(String backgroundId) {
    final currentCanvas = state.canvas; if (currentCanvas == null || currentCanvas.backgroundId == backgroundId) return;
    final newCanvas = currentCanvas.copyWithBackground(backgroundId); _pushToStack(newCanvas);
    state = state.copyWith(canvas: newCanvas, selectedBackgroundId: backgroundId); _scheduleAutoSave();
  }

  void applyEraser(Offset position, double radius) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final List<DrawingElement> newElements = []; bool modified = false;
    for (final element in currentCanvas.elements) {
      if (element is! StrokeElement) { newElements.add(element); continue; }
      final stroke = element; if (stroke.isEraser) continue;
      final List<List<double>> segments = []; List<double> currentSegment = [];
      for (int i = 0; i < stroke.points.length; i += 2) {
        final x = stroke.points[i], y = stroke.points[i + 1];
        if ((Offset(x, y) - position).distance <= radius) { if (currentSegment.isNotEmpty) { segments.add(currentSegment); currentSegment = []; } modified = true; }
        else { currentSegment.addAll([x, y]); }
      }
      if (currentSegment.isNotEmpty) segments.add(currentSegment);
      for (final segmentPoints in segments) { if (segmentPoints.length < 4) continue; newElements.add(StrokeElement(id: segments.length == 1 ? stroke.id : _uuid.v4(), tool: stroke.tool, points: segmentPoints, color: stroke.color, size: stroke.size, isEraser: false)); }
    }
    if (modified) { _updateElements(newElements); _scheduleAutoSave(); }
  }

  void deleteStroke(String strokeId) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final newElements = currentCanvas.elements.where((element) => element.id != strokeId).toList();
    if (newElements.length != currentCanvas.elements.length) { _updateElements(newElements); _scheduleAutoSave(); }
  }

  Future<void> applyFill(Offset position, Size canvasSize) async {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    state = state.copyWith(isSaving: true);
    try {
      const double maxDim = 1024.0; double scale = 1.0;
      if (canvasSize.width > maxDim || canvasSize.height > maxDim) scale = math.min(maxDim / canvasSize.width, maxDim / canvasSize.height);
      final int procWidth = (canvasSize.width * scale).toInt(); final int procHeight = (canvasSize.height * scale).toInt();
      final Offset procPosition = position * scale;
      final recorder = ui.PictureRecorder(); final canvas = Canvas(recorder); canvas.scale(scale);
      canvas.drawRect(Rect.fromLTWH(0, 0, canvasSize.width, canvasSize.height), Paint()..color = const Color(0xFFFFFFFF));
      for (final element in currentCanvas.elements) { if (element is StrokeElement) _drawStrokeForMask(canvas, element); else if (element is ShapeElement) _drawShapeForMask(canvas, element); }
      final picture = recorder.endRecording(); final image = await picture.toImage(procWidth, procHeight);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba); image.dispose();
      if (byteData == null) return;
      final Uint32List pixels = byteData.buffer.asUint32List();
      final filledMask = _BitSet(procWidth * procHeight);
      final seedX = procPosition.dx.toInt().clamp(0, procWidth - 1), seedY = procPosition.dy.toInt().clamp(0, procHeight - 1);
      if (!_isColorMatch(pixels[seedY * procWidth + seedX], 0xFFFFFFFF)) return;

      final List<_Segment> stack = [_Segment(seedX, seedX, seedY, 1), _Segment(seedX, seedX, seedY - 1, -1)];
      while (stack.isNotEmpty) {
        final range = stack.removeLast(); int x = range.x1; final y = range.y;
        if (y < 0 || y >= procHeight) continue;
        while (x >= 0 && _isColorMatch(pixels[y * procWidth + x], 0xFFFFFFFF) && !filledMask.get(y * procWidth + x)) x--;
        final left = x + 1;
        if (left < range.x1) _checkRange(left, range.x1 - 1, y - range.dir, pixels, procWidth, procHeight, filledMask, stack, -range.dir);
        x = range.x1;
        while (x < procWidth && _isColorMatch(pixels[y * procWidth + x], 0xFFFFFFFF) && !filledMask.get(y * procWidth + x)) { filledMask.set(y * procWidth + x, true); x++; }
        final right = x - 1;
        _checkRange(left, right, y + range.dir, pixels, procWidth, procHeight, filledMask, stack, range.dir);
        if (right > range.x2) _checkRange(range.x2 + 1, right, y - range.dir, pixels, procWidth, procHeight, filledMask, stack, -range.dir);
      }

      final List<double> fillPoints = []; final invScale = 1.0 / scale;
      for (int y = 0; y < procHeight; y++) {
        int startX = -1;
        for (int x = 0; x < procWidth; x++) {
          if (filledMask.get(y * procWidth + x)) { if (startX == -1) startX = x; }
          else { if (startX != -1) { fillPoints.addAll([y * invScale, startX * invScale, (x - 1) * invScale]); startX = -1; } }
        }
        if (startX != -1) fillPoints.addAll([y * invScale, startX * invScale, (procWidth - 1) * invScale]);
      }
      if (fillPoints.isEmpty) return;
      final fill = FillElement(id: _uuid.v4(), color: state.selectedColor, size: 1.0, points: fillPoints);
      _updateElements(List<DrawingElement>.from(currentCanvas.elements)..insert(0, fill));
    } catch (e) { debugPrint('DrawingController: Fill failed: $e'); } finally { if (!_isDisposed) state = state.copyWith(isSaving: false); }
  }

  bool _isColorMatch(int color, int target) {
    final r1 = color & 0xFF, g1 = (color >> 8) & 0xFF, b1 = (color >> 16) & 0xFF;
    final r2 = target & 0xFF, g2 = (target >> 8) & 0xFF, b2 = (target >> 16) & 0xFF;
    return (r1 - r2).abs() < 32 && (g1 - g2).abs() < 32 && (b1 - b2).abs() < 32;
  }

  void _checkRange(int x1, int x2, int y, Uint32List pixels, int width, int height, _BitSet mask, List<_Segment> stack, int dir) {
    if (y < 0 || y >= height) return;
    int start = -1;
    for (int x = x1; x <= x2; x++) {
      if (_isColorMatch(pixels[y * width + x], 0xFFFFFFFF) && !mask.get(y * width + x)) { if (start == -1) start = x; }
      else { if (start != -1) { stack.add(_Segment(start, x - 1, y, dir)); start = -1; } }
    }
    if (start != -1) stack.add(_Segment(start, x2, y, dir));
  }

  void _drawStrokeForMask(Canvas canvas, StrokeElement stroke) {
    final paint = Paint()..color = stroke.isEraser ? const Color(0xFFFFFFFF) : const Color(0xFF000000)..strokeWidth = stroke.size + (stroke.isEraser ? 2 : 0)..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round..style = PaintingStyle.stroke;
    if (stroke.isEraser) paint.blendMode = BlendMode.src;
    final path = Path();
    if (stroke.points.length >= 4) {
      path.moveTo(stroke.points[0], stroke.points[1]);
      for (int i = 2; i < stroke.points.length; i += 2) path.lineTo(stroke.points[i], stroke.points[i + 1]);
      canvas.drawPath(path, paint);
    }
  }

  void _drawShapeForMask(Canvas canvas, ShapeElement shape) {
    final paint = Paint()..color = const Color(0xFF000000)..strokeWidth = shape.size..style = PaintingStyle.stroke..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round;
    final rect = Rect.fromPoints(Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY));
    switch (shape.type) {
      case ShapeType.line: canvas.drawLine(Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY), paint);
      case ShapeType.rectangle: canvas.drawRect(rect, paint);
      case ShapeType.circle: canvas.drawCircle(rect.center, rect.size.shortestSide / 2, paint);
      case ShapeType.triangle:
        final path = Path()..moveTo(rect.topCenter.dx, rect.topCenter.dy)..lineTo(rect.bottomLeft.dx, rect.bottomLeft.dy)..lineTo(rect.bottomRight.dx, rect.bottomRight.dy)..close();
        canvas.drawPath(path, paint);
      default: canvas.drawRect(rect, paint);
    }
  }

  void _updateRecentStickers(String stickerId) {
    final newRecents = List<String>.from(state.recentStickerIds);
    newRecents.remove(stickerId); newRecents.insert(0, stickerId);
    if (newRecents.length > 12) newRecents.removeRange(12, newRecents.length);
    state = state.copyWith(recentStickerIds: newRecents);
    unawaited(_repository.putPreference(_prefRecents, jsonEncode(newRecents)));
  }

  void selectElement(String? id) {
    if (state.editingTextId != null && state.editingTextId != id) finalizeText();
    state = state.copyWith(selectedElementId: id, clearSelection: id == null);
    if (id != null) {
      final elements = state.canvas?.elements ?? [];
      final element = elements.cast<DrawingElement?>().firstWhere((e) => e?.id == id, orElse: () => null);
      if (element is TextElement) {
        state = state.copyWith(selectedFontFamily: element.fontFamily, selectedFontSize: element.size, selectedTextAlign: element.textAlign, isBold: element.isBold, selectedColor: element.color);
      }
    }
  }

  DrawingElement? findStickerAt(Offset position) {
    final elements = state.canvas?.elements ?? [];
    for (final element in elements.reversed) {
      if (element is StickerElement) {
        final radius = (element.size * element.scale / 2) + 10;
        if ((Offset(element.x, element.y) - position).distance <= radius) return element;
      } else if (element is TextElement) {
        final textPainter = TextPainter(text: TextSpan(text: element.text.isEmpty ? 'Type something...' : element.text, style: TextStyle(fontSize: element.size * element.scale, fontFamily: element.fontFamily, fontWeight: element.isBold ? FontWeight.bold : FontWeight.normal)), textDirection: ui.TextDirection.ltr)..layout();
        final rect = Rect.fromCenter(center: Offset(element.x, element.y), width: textPainter.width + 60, height: textPainter.height + 60);
        if (rect.contains(position)) return element;
      }
    }
    return null;
  }

  void updateStickerTransform(String id, {double? x, double? y, double? scale, double? rotation}) {
    final canvas = state.canvas; if (canvas == null) return;
    final newElements = canvas.elements.map((e) {
      if (e.id == id) {
        if (e is StickerElement) return StickerElement(id: e.id, color: e.color, size: e.size, stickerId: e.stickerId, x: x ?? e.x, y: y ?? e.y, scale: (scale ?? e.scale).clamp(0.4, 3.0), rotation: rotation ?? e.rotation);
        if (e is TextElement) return TextElement(id: e.id, color: e.color, size: e.size, text: e.text, x: x ?? e.x, y: y ?? e.y, fontFamily: e.fontFamily, isBold: e.isBold, textAlign: e.textAlign, scale: (scale ?? e.scale).clamp(0.4, 5.0), rotation: rotation ?? e.rotation);
      }
      return e;
    }).toList();
    state = state.copyWith(canvas: canvas.copyWithElements(newElements));
  }

  void commitManipulation() { if (state.canvas == null) return; _pushToStack(state.canvas!); _scheduleAutoSave(); }

  void duplicateSticker(String id) {
    final canvas = state.canvas; if (canvas == null) return;
    final original = canvas.elements.firstWhere((e) => e.id == id);
    DrawingElement duplicate;
    if (original is StickerElement) duplicate = StickerElement(id: _uuid.v4(), color: original.color, size: original.size, stickerId: original.stickerId, x: original.x + 20, y: original.y + 20, scale: original.scale, rotation: original.rotation);
    else if (original is TextElement) duplicate = TextElement(id: _uuid.v4(), color: original.color, size: original.size, text: original.text, x: original.x + 20, y: original.y + 20, fontFamily: original.fontFamily, isBold: original.isBold, textAlign: original.textAlign, scale: original.scale, rotation: original.rotation);
    else return;
    _updateElements(List<DrawingElement>.from(canvas.elements)..add(duplicate));
    state = state.copyWith(selectedElementId: duplicate.id); _scheduleAutoSave();
  }

  void deleteElement(String id) {
    final canvas = state.canvas; if (canvas == null) return;
    _updateElements(canvas.elements.where((e) => e.id != id).toList());
    state = state.copyWith(clearSelection: true); _scheduleAutoSave();
  }

  Future<void> saveDrawing() async { if (state.originalArtworkId != null) return updateDrawing(); return saveAsNew(); }

  Future<String> _generateThumbnailBase64(CanvasDrawing drawing) async {
    try {
      const size = Size(1024, 1024); final recorder = ui.PictureRecorder(); final canvas = Canvas(recorder); _drawBackground(canvas, size);
      double minX = double.infinity, minY = double.infinity, maxX = double.negativeInfinity, maxY = double.negativeInfinity;
      for (final element in drawing.elements) {
        if (element is StrokeElement) { for (int i = 0; i < element.points.length; i += 2) { final x = element.points[i], y = element.points[i + 1]; if (x < minX) minX = x; if (x > maxX) maxX = x; if (y < minY) minY = y; if (y > maxY) maxY = y; } }
        else if (element is ShapeElement) { minX = math.min(minX, math.min(element.startX, element.endX)); maxX = math.max(maxX, math.max(element.startX, element.endX)); minY = math.min(minY, math.min(element.startY, element.endY)); maxY = math.max(maxY, math.max(element.startY, element.endY)); }
        else if (element is StampElement) { minX = math.min(minX, element.x - element.size/2); maxX = math.max(maxX, element.x + element.size/2); minY = math.min(minY, element.y - element.size/2); maxY = math.max(maxY, element.y + element.size/2); }
        else if (element is StickerElement) { minX = math.min(minX, element.x - (element.size * element.scale)/2); maxX = math.max(maxX, element.x + (element.size * element.scale)/2); minY = math.min(minY, element.y - (element.size * element.scale)/2); maxY = math.max(maxY, element.y + (element.size * element.scale)/2); }
        else if (element is TextElement) { minX = math.min(minX, element.x - (element.size * element.scale)); maxX = math.max(maxX, element.x + (element.size * element.scale)); minY = math.min(minY, element.y - (element.size * element.scale)); maxY = math.max(maxY, element.y + (element.size * element.scale)); }
      }
      if (minX != double.infinity) {
        final drawWidth = maxX - minX, drawHeight = maxY - minY; final availableSize = size.width * 0.9; final scale = math.min(availableSize / drawWidth, availableSize / drawHeight);
        canvas.translate(size.width / 2, size.height / 2); canvas.scale(scale); canvas.translate(-(minX + drawWidth / 2), -(minY + drawHeight / 2));
      } else canvas.scale(size.width / 400);

      for (final element in drawing.elements) {
        if (element is FillElement) _drawFill(canvas, element);
        else if (element is StrokeElement) _drawStroke(canvas, element);
        else if (element is ShapeElement) _drawShape(canvas, element);
        else if (element is StampElement) _drawStamp(canvas, element);
        else if (element is StickerElement) _drawSticker(canvas, element);
        else if (element is TextElement) _drawText(canvas, element);
      }
      final picture = recorder.endRecording(); final image = await picture.toImage(size.width.toInt(), size.height.toInt());
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png); image.dispose();
      if (byteData == null) return ''; return 'data:image/png;base64,${base64Encode(byteData.buffer.asUint8List())}';
    } catch (e) { debugPrint('DrawingController: Thumbnail failed: $e'); return ''; }
  }

  void _drawStroke(Canvas canvas, StrokeElement stroke) {
    if (stroke.points.length < 4) return;
    final paint = Paint()..color = Color(stroke.color)..strokeWidth = stroke.size..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round..style = PaintingStyle.stroke;
    final path = Path()..moveTo(stroke.points[0], stroke.points[1]);
    for (int i = 2; i < stroke.points.length; i += 2) path.lineTo(stroke.points[i], stroke.points[i + 1]);
    canvas.drawPath(path, paint);
  }

  void _drawShape(Canvas canvas, ShapeElement shape) {
    final paint = Paint()..color = Color(shape.color)..strokeWidth = shape.size..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final rect = Rect.fromPoints(Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY));
    switch (shape.type) {
      case ShapeType.line: canvas.drawLine(Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY), paint); break;
      case ShapeType.rectangle: canvas.drawRect(rect, paint); break;
      case ShapeType.circle: canvas.drawCircle(rect.center, rect.size.shortestSide / 2, paint); break;
      default: canvas.drawRect(rect, paint); break;
    }
  }

  void _drawStamp(Canvas canvas, StampElement stamp) {
    final definition = StampLibrary.getDefinition(stamp.stampType);
    final textPainter = TextPainter(text: TextSpan(text: definition.emoji, style: TextStyle(fontSize: stamp.size)), textDirection: ui.TextDirection.ltr)..layout();
    textPainter.paint(canvas, Offset(stamp.x - textPainter.width / 2, stamp.y - textPainter.height / 2));
  }

  void _drawSticker(Canvas canvas, StickerElement sticker) {
    final definition = StickerLibrary.findById(sticker.stickerId);
    final textPainter = TextPainter(text: TextSpan(text: definition?.assetPath ?? '⭐', style: TextStyle(fontSize: sticker.size * sticker.scale)), textDirection: ui.TextDirection.ltr)..layout();
    canvas.save(); canvas.translate(sticker.x, sticker.y); canvas.rotate(sticker.rotation);
    textPainter.paint(canvas, Offset(-textPainter.width / 2, -textPainter.height / 2)); canvas.restore();
  }

  void _drawText(Canvas canvas, TextElement element) {
    final textPainter = TextPainter(text: TextSpan(text: element.text, style: TextStyle(fontSize: element.size * element.scale, color: Color(element.color))), textDirection: ui.TextDirection.ltr)..layout();
    canvas.save(); canvas.translate(element.x, element.y); canvas.rotate(element.rotation);
    textPainter.paint(canvas, Offset(-textPainter.width / 2, -textPainter.height / 2)); canvas.restore();
  }

  void _drawBackground(Canvas canvas, Size size) {
    final definition = BackgroundLibrary.findById(state.selectedBackgroundId);
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    switch (definition.type) {
      case BackgroundType.color: canvas.drawRect(rect, Paint()..color = definition.color ?? Colors.white); break;
      case BackgroundType.gradient: if (definition.gradient != null) canvas.drawRect(rect, Paint()..shader = definition.gradient!.createShader(rect)); break;
      default: canvas.drawRect(rect, Paint()..color = const Color(0xFFF5F5F5)); break;
    }
  }

  void _drawFill(Canvas canvas, FillElement fill) {
    final paint = Paint()..color = Color(fill.color)..style = PaintingStyle.stroke..strokeWidth = 1.0;
    for (int i = 0; i < fill.points.length; i += 3) canvas.drawLine(Offset(fill.points[i + 1], fill.points[i]), Offset(fill.points[i + 2], fill.points[i]), paint);
  }

  Future<void> updateDrawing() async {
    final canvas = state.canvas; final id = state.originalArtworkId; if (canvas == null || id == null || _isDisposed) return;
    state = state.copyWith(isSaving: true, error: null, isToolPanelExpanded: false);
    final thumbnail = await _generateThumbnailBase64(canvas);
    final result = await ViewState.guard<void>(() async {
      await _repository.saveStrokes(canvas.copyWithId(id));
      
      // Cleanup temporary session backup
      try { await _repository.deleteDraft(DrawingRepository.globalDraftId); } catch (_) {}

      final galleryRepo = ref.read(RepositoryProviders.galleryRepository);
      final existing = await galleryRepo.getItemById(id);
      await galleryRepo.updateItem(GalleryItem(
        artworkId: id, 
        title: existing.title, 
        thumbnailPath: thumbnail.isNotEmpty ? thumbnail : existing.thumbnailPath, 
        updatedAt: DateTime.now(),
        isDraft: false,
      ));
      if (ref.exists(galleryControllerProvider)) unawaited(ref.read(galleryControllerProvider.notifier).refresh());
    });
    if (!_isDisposed) {
      state = state.copyWith(isSaving: false);
      result.maybeWhen(
        data: (_) {
          state = state.copyWith(isDirty: false);
          unawaited(_track(DrawingAnalyticsEvents.drawingUpdated, {'artwork_id': id}));
          // Trigger for Rate Us eligibility
          ref.read(settingsControllerProvider.notifier).incrementInteractionCount();
        },
        failure: (failure) => state = state.copyWith(error: failure),
        orElse: () {},
      );
    }
  }

  Future<void> saveAsNew() async {
    final canvas = state.canvas;
    if (canvas == null || _isDisposed) return;
    state = state.copyWith(isSaving: true, error: null, isToolPanelExpanded: false);
    final newId = _uuid.v4();
    final thumbnail = await _generateThumbnailBase64(canvas);
    String generatedTitle = 'Picture';
    final result = await ViewState.guard<void>(() async {
      await _repository.saveStrokes(canvas.copyWithId(newId));

      // Cleanup temporary session backup
      try { await _repository.deleteDraft(DrawingRepository.globalDraftId); } catch (_) {}

      final galleryRepo = ref.read(RepositoryProviders.galleryRepository);
      final items = await galleryRepo.getItems();
      int maxN = 0;
      for (final item in items) {
        if (item.title.startsWith('Picture ')) {
          final n = int.tryParse(item.title.replaceFirst('Picture ', ''));
          if (n != null && n > maxN) maxN = n;
        }
      }
      generatedTitle = 'Picture ${maxN + 1}';
      await galleryRepo.addItem(GalleryItem(
          artworkId: newId,
          title: generatedTitle,
          thumbnailPath: thumbnail,
          updatedAt: DateTime.now(),
          isDraft: false,
      ));
      if (ref.exists(galleryControllerProvider)) unawaited(ref.read(galleryControllerProvider.notifier).refresh());
    });
    if (!_isDisposed) {
      state = state.copyWith(isSaving: false);
      result.maybeWhen(
        data: (_) {
          state = state.copyWith(
              canvas: canvas.copyWithId(newId).copyWithSourceId(newId),
              originalArtworkId: newId,
              title: generatedTitle,
              isDirty: false);
          unawaited(_track(DrawingAnalyticsEvents.drawingSaved, {'artwork_id': newId}));
          // Trigger for Rate Us eligibility
          ref.read(settingsControllerProvider.notifier).incrementInteractionCount();
        },
        failure: (failure) => state = state.copyWith(error: failure),
        orElse: () {},
      );
    }
  }

  /// Internal session backup (not user-facing).
  Future<void> _saveSessionBackup() async {
    final canvas = state.canvas; if (canvas == null || _isDisposed) return;
    final backup = canvas.copyWithId(DrawingRepository.globalDraftId).copyWithSourceId(state.originalArtworkId);
    await ViewState.guard<void>(() => _repository.saveDraft(backup));
  }

  void discard() {
    // Cleanup temporary session backup
    unawaited(_repository.deleteDraft(DrawingRepository.globalDraftId));
    state = state.copyWith(isDirty: false);
  }

  void _updateElements(List<DrawingElement> newElements) {
    final currentCanvas = state.canvas; if (currentCanvas == null) return;
    final newCanvas = currentCanvas.copyWithElements(newElements);
    _pushToStack(newCanvas); state = state.copyWith(canvas: newCanvas);
  }

  void _pushToStack(CanvasDrawing newCanvas) {
    state = state.copyWith(undoStack: List<CanvasDrawing>.from(state.undoStack)..add(newCanvas), redoStack: const [], isDirty: state.isDirty ? null : true, clearError: true);
  }

  void _scheduleAutoSave() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(const Duration(seconds: 2), () { if (!_isDisposed) _saveSessionBackup(); });
  }

  Future<void> _track(String name, [Map<String, Object> properties = const {}]) async {
    if (_isDisposed) return;
    try { 
      await _analytics.trackEvent(AnalyticsEvent(name: name, properties: properties)); 
    } on Object {}
  }
}

extension on CanvasDrawing {
  CanvasDrawing copyWithElements(List<DrawingElement> elements) { return CanvasDrawing(artworkId: artworkId, sourceArtworkId: sourceArtworkId, updatedAt: DateTime.now(), elements: elements, backgroundId: backgroundId); }
  CanvasDrawing copyWithId(String id) { return CanvasDrawing(artworkId: id, sourceArtworkId: sourceArtworkId, updatedAt: updatedAt, elements: elements, backgroundId: backgroundId); }
  CanvasDrawing copyWithSourceId(String? sourceId) { return CanvasDrawing(artworkId: artworkId, sourceArtworkId: sourceId, updatedAt: updatedAt, elements: elements, backgroundId: backgroundId); }
  CanvasDrawing copyWithBackground(String backgroundId) { return CanvasDrawing(artworkId: artworkId, sourceArtworkId: sourceArtworkId, updatedAt: DateTime.now(), elements: elements, backgroundId: backgroundId); }
}

final drawingControllerProvider = NotifierProvider<DrawingController, DrawingState>(DrawingController.new);

class _Segment { const _Segment(this.x1, this.x2, this.y, this.dir); final int x1, x2, y, dir; }

class _BitSet {
  _BitSet(int length) : _data = Uint32List((length + 31) ~/ 32);
  final Uint32List _data;
  bool get(int index) => (_data[index >> 5] & (1 << (index & 31))) != 0;
  void set(int index, bool value) { if (value) _data[index >> 5] |= (1 << (index & 31)); else _data[index >> 5] &= ~(1 << (index & 31)); }
}
