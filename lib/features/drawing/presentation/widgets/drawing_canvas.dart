import 'dart:math' as math;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../shared/widgets/shared_widgets.dart';

import '../../../../kds/kds.dart';
import '../../application/state/drawing_state.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/background_library.dart';
import '../../domain/entities/stamp_library.dart';
import '../../domain/entities/sticker_library.dart';
import '../controllers/drawing_controller.dart';

/// A performance-optimized drawing surface (Feature-03).
/// 
/// Premium 2026 update: supports sticker manipulation (Feature-06C).
class DrawingCanvas extends ConsumerStatefulWidget {
  const DrawingCanvas({super.key});

  @override
  ConsumerState<DrawingCanvas> createState() => _DrawingCanvasState();
}

class _DrawingCanvasState extends ConsumerState<DrawingCanvas> {
  static const _uuid = Uuid();
  
  // Drawing state
  List<double>? _currentStrokePoints;
  Offset? _cursorPosition;
  Offset? _shapeStartPoint;
  bool _hasTriggeredCollapse = false;

  // Manipulation state
  bool _isManipulating = false;
  Offset? _initialFocalPoint;
  double _initialScale = 1.0;
  double _initialRotation = 0.0;
  Offset? _initialElementPos;

  late final ScaleGestureRecognizer _scaleRecognizer;

  @override
  void initState() {
    super.initState();
    _scaleRecognizer = ScaleGestureRecognizer()
      ..onStart = _onScaleStart
      ..onUpdate = _onScaleUpdate
      ..onEnd = _onScaleEnd;
  }

  @override
  void dispose() {
    _scaleRecognizer.dispose();
    super.dispose();
  }

  void _onPointerDown(PointerDownEvent event) {
    if (event.kind == PointerDeviceKind.mouse && event.buttons == kSecondaryMouseButton) {
      _showContextMenu(context, event.position);
      return;
    }

    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);

    final sticker = controller.findStickerAt(event.localPosition);
    
    if (sticker != null) {
      _isManipulating = true;
      controller.selectElement(sticker.id);
      // Pass the event to the recognizer
      _scaleRecognizer.addPointer(event);
    } else {
      _isManipulating = false;
      
      // If we were editing text and touched empty space, finalize it.
      if (state.editingTextId != null) {
        controller.finalizeText();
      }

      if (state.selectedElementId != null) {
        controller.selectElement(null);
      }
      _startDrawing(event.localPosition);
    }
  }

  void _onPointerMove(PointerMoveEvent event) {
    if (!_isManipulating) {
      _updateDrawing(event.localPosition);
    }
    // If manipulating, recognizer handles it via its own pointer tracking
  }

  void _onPointerUp(PointerUpEvent event) {
    if (!_isManipulating) {
      _endDrawing();
    }
  }

  void _onScaleStart(ScaleStartDetails details) {
    final state = ref.read(drawingControllerProvider);
    final selectedId = state.selectedElementId;
    if (selectedId == null) return;

    final elements = state.canvas?.elements ?? [];
    final element = elements.cast<DrawingElement?>().firstWhere(
          (e) => e?.id == selectedId,
          orElse: () => null,
        );
    
    if (element is StickerElement) {
      _initialFocalPoint = details.localFocalPoint;
      _initialScale = element.scale;
      _initialRotation = element.rotation;
      _initialElementPos = Offset(element.x, element.y);
    } else if (element is TextElement) {
      _initialFocalPoint = details.localFocalPoint;
      _initialScale = element.scale;
      _initialRotation = element.rotation;
      _initialElementPos = Offset(element.x, element.y);
    }
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);
    final selectedId = state.selectedElementId;

    if (selectedId != null && _initialFocalPoint != null && _initialElementPos != null) {
      final Offset delta = details.localFocalPoint - _initialFocalPoint!;
      
      controller.updateStickerTransform(
        selectedId,
        x: _initialElementPos!.dx + delta.dx,
        y: _initialElementPos!.dy + delta.dy,
        scale: _initialScale * details.scale,
        rotation: _initialRotation + details.rotation,
      );
    }
  }

  void _onScaleEnd(ScaleEndDetails details) {
    final state = ref.read(drawingControllerProvider);
    if (state.selectedElementId != null) {
      ref.read(drawingControllerProvider.notifier).commitManipulation();
    }
    setState(() {
      _isManipulating = false;
      _initialFocalPoint = null;
      _initialElementPos = null;
    });
  }

  void _startDrawing(Offset position) {
    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);

    _cursorPosition = position;
    _hasTriggeredCollapse = false;

    if (state.selectedTool == DrawingTool.eraser) {
      controller.applyEraser(position, state.selectedSize);
    } else if (state.selectedTool == DrawingTool.shapes) {
      _shapeStartPoint = position;
      controller.updateActiveShape(position, position);
    } else if (state.selectedTool == DrawingTool.stamps) {
      controller.addStamp(position);
      controller.collapseToolPanel();
    } else if (state.selectedTool == DrawingTool.stickers) {
      controller.addSticker(position);
      controller.collapseToolPanel();
    } else if (state.selectedTool == DrawingTool.fill) {
      controller.applyFill(position, context.size!);
      controller.collapseToolPanel();
    } else if (state.selectedTool == DrawingTool.brush) {
      setState(() {
        _currentStrokePoints = [position.dx, position.dy];
      });
    }
  }

  void _updateDrawing(Offset position) {
    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);

    setState(() {
      _cursorPosition = position;
    });

    if (!_hasTriggeredCollapse && _cursorPosition != null) {
      // Threshold check for auto-collapse
      controller.collapseToolPanel();
      _hasTriggeredCollapse = true;
    }

    if (state.selectedTool == DrawingTool.eraser) {
      controller.applyEraser(position, state.selectedSize);
    } else if (state.selectedTool == DrawingTool.shapes) {
      if (_shapeStartPoint != null) {
        controller.updateActiveShape(_shapeStartPoint!, position);
      }
    } else if (_currentStrokePoints != null) {
      setState(() {
        _currentStrokePoints = List<double>.from(_currentStrokePoints!)..addAll([position.dx, position.dy]);
      });
    }
  }

  void _endDrawing() {
    final controller = ref.read(drawingControllerProvider.notifier);
    final state = ref.read(drawingControllerProvider);

    if (state.selectedTool == DrawingTool.brush && _currentStrokePoints != null) {
      controller.addStroke(StrokeElement(
        id: _uuid.v4(),
        tool: 'brush',
        points: List<double>.from(_currentStrokePoints!),
        color: state.selectedColor,
        size: state.selectedSize,
        brushType: state.selectedBrushType,
      ));
    } else if (state.selectedTool == DrawingTool.shapes) {
      controller.commitShape();
    }

    setState(() {
      _currentStrokePoints = null;
      _cursorPosition = null;
      _shapeStartPoint = null;
    });
  }

  void _showContextMenu(BuildContext context, Offset position) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(drawingControllerProvider.notifier);
    final state = ref.read(drawingControllerProvider);

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(position.dx, position.dy, position.dx, position.dy),
      items: <PopupMenuEntry>[
        PopupMenuItem(
          enabled: state.undoStack.length > 1,
          onTap: controller.undo,
          child: Row(
            children: [
              const Icon(Icons.undo_rounded, size: 20),
              const SizedBox(width: 8),
              Text(l10n.drawActionUndo),
            ],
          ),
        ),
        PopupMenuItem(
          enabled: state.redoStack.isNotEmpty,
          onTap: controller.redo,
          child: Row(
            children: [
              const Icon(Icons.redo_rounded, size: 20),
              const SizedBox(width: 8),
              Text(l10n.drawActionRedo),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          onTap: () => _confirmClear(context, controller, l10n),
          child: Row(
            children: [
              Icon(Icons.delete_outline_rounded, size: 20, color: Theme.of(context).colorScheme.error),
              const SizedBox(width: 8),
              Text(l10n.drawActionDelete, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmClear(BuildContext context, DrawingController controller, AppLocalizations l10n) async {
    // We need to wait for the menu to close before showing the dialog
    await Future.delayed(Duration.zero);
    if (!mounted) return;
    
    await AuroraDialog.show(
      context,
      title: l10n.drawClearDialogTitle,
      message: l10n.drawClearDialogMessage,
      confirmLabel: l10n.drawClearDialogConfirm,
      cancelLabel: l10n.commonCancel,
      onConfirm: () {
        Navigator.of(context).pop();
        controller.clearCanvas();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(drawingControllerProvider);
    final elements = state.canvas?.elements ?? [];

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            Listener(
              onPointerDown: _onPointerDown,
              onPointerMove: _onPointerMove,
              onPointerUp: _onPointerUp,
              child: RepaintBoundary(
                child: CustomPaint(
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                  painter: _CanvasPainter(
                    elements: elements,
                    backgroundId: state.selectedBackgroundId,
                    colorScheme: Theme.of(context).colorScheme,
                    currentStroke: _currentStrokePoints,
                    activeShape: state.activeShape,
                    currentColor: state.selectedColor,
                    currentSize: state.selectedSize,
                    selectedTool: state.selectedTool,
                    selectedBrushType: state.selectedBrushType,
                    cursorPosition: _cursorPosition,
                    selectedElementId: state.selectedElementId,
                  ),
                ),
              ),
            ),
            
            // Contextual Sticker Actions (Feature-06C)
            if (state.selectedElementId != null)
              _StickerActionsOverlay(
                elementId: state.selectedElementId!,
                elements: elements,
              ),
          ],
        );
      },
    );
  }
}

class _StickerActionsOverlay extends ConsumerWidget {
  const _StickerActionsOverlay({
    required this.elementId,
    required this.elements,
  });

  final String elementId;
  final List<DrawingElement> elements;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final element = elements.firstWhere(
      (e) => e.id == elementId,
      orElse: () => const StickerElement(id: '', color: 0, size: 0, stickerId: '', x: 0, y: 0),
    );
    
    if (element.id.isEmpty) return const SizedBox.shrink();

    final controller = ref.read(drawingControllerProvider.notifier);
    
    double x = 0;
    double y = 0;
    double effectiveHeight = 0;

    if (element is StickerElement) {
      x = element.x;
      y = element.y;
      effectiveHeight = element.size * element.scale;
    } else if (element is TextElement) {
      x = element.x;
      y = element.y;
      effectiveHeight = element.size * element.scale;
    } else {
      return const SizedBox.shrink();
    }

    // Position action bar above sticker
    return Positioned(
      left: x - 80,
      top: y - (effectiveHeight / 2) - 60,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: KdsSpacing.xs),
        borderRadius: BorderRadius.circular(100),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (element is TextElement)
              IconButton(
                icon: const Icon(Icons.edit_rounded, size: 20),
                onPressed: () => controller.setTool(DrawingTool.text),
                tooltip: 'Edit text',
              ),
            IconButton(
              icon: const Icon(Icons.copy_rounded, size: 20),
              onPressed: () => controller.duplicateSticker(elementId),
              tooltip: 'Duplicate',
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              color: Theme.of(context).colorScheme.error,
              onPressed: () => controller.deleteElement(elementId),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  const _CanvasPainter({
    required this.elements,
    required this.backgroundId,
    required this.colorScheme,
    required this.currentStroke,
    required this.activeShape,
    required this.currentColor,
    required this.currentSize,
    required this.selectedTool,
    required this.selectedBrushType,
    this.cursorPosition,
    this.selectedElementId,
  });

  final List<DrawingElement> elements;
  final String backgroundId;
  final ColorScheme colorScheme;
  final List<double>? currentStroke;
  final ShapeElement? activeShape;
  final int currentColor;
  final double currentSize;
  final DrawingTool selectedTool;
  final BrushType selectedBrushType;
  final Offset? cursorPosition;
  final String? selectedElementId;

  @override
  void paint(Canvas canvas, Size size) {
    // Draw background (Feature-07A Fix)
    _drawBackground(canvas, size);

    // Draw committed elements
    for (final element in elements) {
      if (element is FillElement) {
        _drawFill(canvas, element);
      } else if (element is StrokeElement) {
        if (element.isEraser) continue;
        _drawStroke(canvas, element);
      } else if (element is ShapeElement) {
        _drawShape(canvas, element);
      } else if (element is StampElement) {
        _drawStamp(canvas, element);
      } else if (element is StickerElement) {
        _drawSticker(canvas, element, isSelected: element.id == selectedElementId);
      } else if (element is TextElement) {
        _drawText(canvas, element, isSelected: element.id == selectedElementId);
      }
    }

    // Draw active stroke
    if (currentStroke != null && selectedTool == DrawingTool.brush) {
      _drawPoints(canvas, currentStroke!, currentColor, currentSize, selectedBrushType);
    }

    // Draw active shape preview
    if (activeShape != null && selectedTool == DrawingTool.shapes) {
      _drawShape(canvas, activeShape!);
    }

    // Draw cursor indicator
    if (cursorPosition != null) {
      final isEraser = selectedTool == DrawingTool.eraser;
      
      final cursorPaint = Paint()
        ..color = isEraser 
            ? Colors.grey.withValues(alpha: 0.3)
            : Color(currentColor).withValues(alpha: 0.5)
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(cursorPosition!, currentSize, cursorPaint);

      final outlinePaint = Paint()
        ..color = isEraser ? Colors.black54 : Color(currentColor)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;
      
      canvas.drawCircle(cursorPosition!, currentSize, outlinePaint);
    }
  }

  void _drawBackground(Canvas canvas, Size size) {
    final definition = BackgroundLibrary.findById(backgroundId);
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    switch (definition.type) {
      case BackgroundType.color:
        canvas.drawRect(rect, Paint()..color = definition.color ?? Colors.white);
        break;
      
      case BackgroundType.gradient:
        if (definition.gradient != null) {
          canvas.drawRect(rect, Paint()..shader = definition.gradient!.createShader(rect));
        } else {
          canvas.drawRect(rect, Paint()..color = Colors.white);
        }
        break;

      case BackgroundType.pattern:
        _drawThemedBackground(canvas, size, definition);
        break;
    }
  }

  void _drawThemedBackground(Canvas canvas, Size size, BackgroundDefinition definition) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final bgId = definition.id;

    // Default base fill
    canvas.drawRect(rect, Paint()..color = Colors.white);

    if (definition.category == BackgroundCategory.patterns) {
      _drawPattern(canvas, size, definition);
      return;
    }

    switch (bgId) {
      // --- NATURE ---
      case 'bg_meadow':
        final paint = Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFA5D6A7)],
          ).createShader(rect);
        canvas.drawRect(rect, paint);
        break;
      case 'bg_forest':
        final paint = Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
          ).createShader(rect);
        canvas.drawRect(rect, paint);
        // Add \"trunks\"
        final trunkPaint = Paint()..color = Colors.black.withValues(alpha: 0.1);
        for (int i = 0; i < 10; i++) {
          canvas.drawRect(Rect.fromLTWH(i * size.width / 10 + 20, 0, 40, size.height), trunkPaint);
        }
        break;
      case 'bg_garden':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFF1F8E9));
        final flowerPaint = Paint()..style = PaintingStyle.fill;
        final random = math.Random(42);
        for (int i = 0; i < 30; i++) {
          flowerPaint.color = [Colors.pink, Colors.yellow, Colors.purple][random.nextInt(3)].withValues(alpha: 0.15);
          canvas.drawCircle(Offset(random.nextDouble() * size.width, random.nextDouble() * size.height), 15 + random.nextDouble() * 20, flowerPaint);
        }
        break;
      case 'bg_mountain':
        final skyPaint = Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFBBDEFB), Color(0xFF90CAF9)],
          ).createShader(rect);
        canvas.drawRect(rect, skyPaint);
        final mountPaint = Paint()..color = const Color(0xFF78909C).withValues(alpha: 0.4);
        final path = Path();
        path.moveTo(0, size.height);
        path.lineTo(size.width * 0.3, size.height * 0.5);
        path.lineTo(size.width * 0.6, size.height);
        path.moveTo(size.width * 0.4, size.height);
        path.lineTo(size.width * 0.8, size.height * 0.4);
        path.lineTo(size.width, size.height);
        canvas.drawPath(path, mountPaint);
        break;
      case 'bg_woodland':
        final paint = Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF8D6E63), Color(0xFF4E342E)],
          ).createShader(rect);
        canvas.drawRect(rect, paint);
        break;

      // --- SKY ---
      case 'bg_day_sky':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF4FC3F7), Color(0xFF81D4FA)]).createShader(rect));
        break;
      case 'bg_sunset_sky':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFB8C00), Color(0xFFF06292)]).createShader(rect));
        break;
      case 'bg_cloudy_sky':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFE1F5FE));
        final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.7);
        for (int i = 0; i < 8; i++) {
          final random = math.Random(i);
          canvas.drawOval(Rect.fromCenter(center: Offset(random.nextDouble() * size.width, random.nextDouble() * size.height * 0.6), width: 150, height: 80), cloudPaint);
        }
        break;
      case 'bg_rainbow_sky':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFE3F2FD));
        final rbColors = [Colors.red, Colors.orange, Colors.yellow, Colors.green, Colors.blue, Colors.indigo, Colors.purple];
        for (int i = 0; i < rbColors.length; i++) {
          final rbPaint = Paint()
            ..color = rbColors[i].withValues(alpha: 0.2)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 25;
          canvas.drawCircle(Offset(size.width / 2, size.height + 100), 500 - (i * 25.0), rbPaint);
        }
        break;
      case 'bg_starry_sky':
        canvas.drawRect(rect, Paint()..color = const Color(0xFF0D47A1));
        _drawStars(canvas, size, 120);
        break;

      // --- OCEAN ---
      case 'bg_shallow_sea':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF80DEEA), Color(0xFF26C6DA)]).createShader(rect));
        break;
      case 'bg_deep_ocean':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF01579B), Color(0xFF004D40)]).createShader(rect));
        break;
      case 'bg_coral_reef':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF4DD0E1), Color(0xFF00ACC1)]).createShader(rect));
        final coralPaint = Paint()..style = PaintingStyle.fill;
        final random = math.Random(1);
        for (int i = 0; i < 15; i++) {
          coralPaint.color = [Colors.deepOrange, Colors.purpleAccent, Colors.pinkAccent][random.nextInt(3)].withValues(alpha: 0.3);
          canvas.drawCircle(Offset(random.nextDouble() * size.width, size.height - random.nextDouble() * 100), 30 + random.nextDouble() * 40, coralPaint);
        }
        break;
      case 'bg_beach':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF29B6F6), Color(0xFFFFF176)], stops: [0.7, 1.0]).createShader(rect));
        break;
      case 'bg_underwater':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0288D1), Color(0xFF01579B)]).createShader(rect));
        final rayPaint = Paint()..color = Colors.white.withValues(alpha: 0.08);
        for (int i = 0; i < 5; i++) {
          final path = Path();
          path.moveTo(size.width * 0.2 * i, 0);
          path.lineTo(size.width * 0.2 * i + 100, 0);
          path.lineTo(size.width * 0.2 * i - 200, size.height);
          path.lineTo(size.width * 0.2 * i - 300, size.height);
          path.close();
          canvas.drawPath(path, rayPaint);
        }
        break;

      // --- SPACE ---
      case 'bg_galaxy':
        canvas.drawRect(rect, Paint()..color = const Color(0xFF121212));
        final nebPaint = Paint()..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);
        nebPaint.color = Colors.deepPurple.withValues(alpha: 0.25);
        canvas.drawCircle(Offset(size.width * 0.3, size.height * 0.4), 180, nebPaint);
        nebPaint.color = Colors.blue.withValues(alpha: 0.15);
        canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.6), 220, nebPaint);
        _drawStars(canvas, size, 150);
        break;
      case 'bg_deep_space':
        canvas.drawRect(rect, Paint()..color = Colors.black);
        _drawStars(canvas, size, 200);
        break;
      case 'bg_planet_field':
        canvas.drawRect(rect, Paint()..color = const Color(0xFF0A0E21));
        final planetPaint = Paint()..color = Colors.white.withValues(alpha: 0.15);
        canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.3), 60, planetPaint);
        canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.7), 100, planetPaint);
        _drawStars(canvas, size, 100);
        break;
      case 'bg_nebula':
        canvas.drawRect(rect, Paint()..color = const Color(0xFF1A0A2E));
        final nebPaint = Paint()..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100);
        nebPaint.color = Colors.pinkAccent.withValues(alpha: 0.2);
        canvas.drawCircle(Offset(size.width / 2, size.height / 2), 300, nebPaint);
        _drawStars(canvas, size, 120);
        break;
      case 'bg_moonlight':
        canvas.drawRect(rect, Paint()..color = const Color(0xFF0F2027));
        final moonPaint = Paint()..color = Colors.white.withValues(alpha: 0.25);
        canvas.drawCircle(const Offset(80, 80), 55, moonPaint);
        _drawStars(canvas, size, 80);
        break;

      // --- SEASONAL ---
      case 'bg_spring':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFF1F8E9));
        final random = math.Random(10);
        final blossomPaint = Paint()..color = Colors.pinkAccent.withValues(alpha: 0.15);
        for (int i = 0; i < 40; i++) {
          canvas.drawCircle(Offset(random.nextDouble() * size.width, random.nextDouble() * size.height), 12, blossomPaint);
        }
        break;
      case 'bg_summer':
        canvas.drawRect(rect, Paint()..shader = const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFF9C4), Color(0xFFB3E5FC)]).createShader(rect));
        break;
      case 'bg_autumn':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFFFF3E0));
        final leafPaint = Paint()..color = Colors.orange.withValues(alpha: 0.2);
        final random = math.Random(20);
        for (int i = 0; i < 25; i++) {
          final x = random.nextDouble() * size.width;
          final y = random.nextDouble() * size.height;
          canvas.drawOval(Rect.fromCenter(center: Offset(x, y), width: 35, height: 18), leafPaint);
        }
        break;
      case 'bg_winter':
        canvas.drawRect(rect, Paint()..color = const Color(0xFFE1F5FE));
        final snowPaint = Paint()..color = Colors.white.withValues(alpha: 0.9);
        final random = math.Random(30);
        for (int i = 0; i < 100; i++) {
          canvas.drawCircle(Offset(random.nextDouble() * size.width, random.nextDouble() * size.height), 2.5, snowPaint);
        }
        break;

      default:
        canvas.drawRect(rect, Paint()..color = Colors.white);
    }
  }

  void _drawStars(Canvas canvas, Size size, int count) {
    final random = math.Random(42);
    for (int i = 0; i < count; i++) {
      final starPaint = Paint()..color = Colors.white.withValues(alpha: 0.3 + random.nextDouble() * 0.4);
      canvas.drawCircle(Offset(random.nextDouble() * size.width, random.nextDouble() * size.height), 0.5 + random.nextDouble() * 1.0, starPaint);
    }
  }

  void _drawPattern(Canvas canvas, Size size, BackgroundDefinition definition) {
    final bgId = definition.id;
    
    switch (bgId) {
      case 'bg_polka_dots':
        canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFFF5F5F5));
        final dotPaint = Paint()..color = colorScheme.primary.withValues(alpha: 0.08);
        const spacing = 60.0;
        for (double x = 0; x < size.width; x += spacing) {
          for (double y = 0; y < size.height; y += spacing) {
            canvas.drawCircle(Offset(x + 30, y + 30), 10, dotPaint);
          }
        }
        break;
      case 'bg_soft_stripes':
        canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFFFAFAFA));
        final linePaint = Paint()..color = colorScheme.secondary.withValues(alpha: 0.06)..strokeWidth = 25;
        const spacing = 80.0;
        for (double x = -size.height; x < size.width; x += spacing) {
          canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), linePaint);
        }
        break;
      case 'bg_stars_pattern':
      case 'bg_hearts_pattern':
      case 'bg_confetti':
        canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFFF5F5F5));
        final textPainter = TextPainter(
          textDirection: TextDirection.ltr,
        );
        final symbol = definition.icon ?? '⭐';
        const spacingX = 120.0;
        const spacingY = 120.0;
        final random = math.Random(bgId.hashCode);
        
        for (double x = 0; x < size.width; x += spacingX) {
          for (double y = 0; y < size.height; y += spacingY) {
            final offset = (y / spacingY).floor() % 2 == 0 ? 0.0 : 60.0;
            final color = bgId == 'bg_confetti' 
                ? [Colors.blue, Colors.red, Colors.yellow, Colors.green][random.nextInt(4)]
                : Colors.black;
            
            textPainter.text = TextSpan(
              text: symbol,
              style: TextStyle(fontSize: 28, color: color.withValues(alpha: 0.1)),
            );
            textPainter.layout();
            textPainter.paint(canvas, Offset(x + offset, y));
          }
        }
        break;
      default:
        canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFFF5F5F5));
    }
  }

  void _drawFill(Canvas canvas, FillElement fill) {
    final paint = Paint()
      ..color = Color(fill.color)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    
    // Draw each scanline segment stored in fill.points [y, x1, x2]
    for (int i = 0; i < fill.points.length; i += 3) {
      final y = fill.points[i];
      final x1 = fill.points[i + 1];
      final x2 = fill.points[i + 2];
      canvas.drawLine(Offset(x1, y), Offset(x2, y), paint);
    }
  }

  void _drawStroke(Canvas canvas, StrokeElement stroke) {
    _drawPoints(canvas, stroke.points, stroke.color, stroke.size, stroke.brushType);
  }

  void _drawPoints(Canvas canvas, List<double> points, int color, double size, BrushType brushType) {
    if (points.length < 4) return;

    final basePaint = Paint()
      ..color = Color(color)
      ..strokeWidth = size
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(points[0], points[1]);

    for (int i = 2; i < points.length; i += 2) {
      path.lineTo(points[i], points[i + 1]);
    }

    switch (brushType) {
      case BrushType.pencil:
        canvas.drawPath(path, basePaint);
      
      case BrushType.marker:
        canvas.drawPath(path, basePaint..strokeCap = StrokeCap.square);

      case BrushType.crayon:
        final crayonPaint = basePaint
          ..color = Color(color).withValues(alpha: 0.7)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.5);
        
        canvas.drawPath(path, crayonPaint);
        canvas.save();
        canvas.translate(0.5, 0.5);
        canvas.drawPath(path, crayonPaint..color = Color(color).withValues(alpha: 0.3));
        canvas.restore();

      case BrushType.paintBrush:
        final paintBrushPaint = basePaint
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, size * 0.2);
        canvas.drawPath(path, paintBrushPaint);

      case BrushType.neon:
        final glowPaint = Paint()
          ..color = Color(color).withValues(alpha: 0.4)
          ..strokeWidth = size * 2.0
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, size * 0.5);
        
        canvas.drawPath(path, glowPaint);
        canvas.drawPath(path, basePaint..color = Colors.white.withValues(alpha: 0.9)..strokeWidth = size * 0.5);
        canvas.drawPath(path, basePaint..color = Color(color));
    }
  }

  void _drawShape(Canvas canvas, ShapeElement shape) {
    final paint = Paint()
      ..color = Color(shape.color)
      ..strokeWidth = shape.size
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rect = Rect.fromPoints(
      Offset(shape.startX, shape.startY),
      Offset(shape.endX, shape.endY),
    );

    switch (shape.type) {
      case ShapeType.line:
        canvas.drawLine(Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY), paint);
      case ShapeType.rectangle:
        canvas.drawRect(rect, paint);
      case ShapeType.circle:
        final radius = rect.size.shortestSide / 2;
        canvas.drawCircle(rect.center, radius, paint);
      case ShapeType.triangle:
        final path = Path();
        path.moveTo(rect.topCenter.dx, rect.topCenter.dy);
        path.lineTo(rect.bottomLeft.dx, rect.bottomLeft.dy);
        path.lineTo(rect.bottomRight.dx, rect.bottomRight.dy);
        path.close();
        canvas.drawPath(path, paint);
      case ShapeType.star:
        _drawStar(canvas, rect.center, 5, rect.width / 2, rect.width / 4, paint);
      case ShapeType.heart:
        _drawHeart(canvas, rect, paint);
      case ShapeType.arrow:
        _drawArrow(canvas, Offset(shape.startX, shape.startY), Offset(shape.endX, shape.endY), paint);
    }
  }

  void _drawStar(Canvas canvas, Offset center, int points, double outerRadius, double innerRadius, Paint paint) {
    final path = Path();
    final double angle = math.pi / points;

    for (int i = 0; i < 2 * points; i++) {
      final double r = (i % 2 == 0) ? outerRadius : innerRadius;
      final double x = center.dx + math.cos(i * angle - math.pi / 2) * r;
      final double y = center.dy + math.sin(i * angle - math.pi / 2) * r;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Rect rect, Paint paint) {
    final path = Path();
    final width = rect.width;
    final height = rect.height;
    
    path.moveTo(rect.left + width / 2, rect.top + height * 0.25);
    path.cubicTo(
        rect.left + width * 0.2, rect.top, 
        rect.left, rect.top + height * 0.5, 
        rect.left + width / 2, rect.bottom);
    path.moveTo(rect.left + width / 2, rect.top + height * 0.25);
    path.cubicTo(
        rect.left + width * 0.8, rect.top, 
        rect.right, rect.top + height * 0.5, 
        rect.left + width / 2, rect.bottom);
    
    canvas.drawPath(path, paint);
  }

  void _drawArrow(Canvas canvas, Offset start, Offset end, Paint paint) {
    canvas.drawLine(start, end, paint);
    
    final angle = math.atan2(end.dy - start.dy, end.dx - start.dx);
    const arrowSize = 15.0;
    
    final p1 = Offset(
      end.dx - arrowSize * math.cos(angle - math.pi / 6),
      end.dy - arrowSize * math.sin(angle - math.pi / 6),
    );
    final p2 = Offset(
      end.dx - arrowSize * math.cos(angle + math.pi / 6),
      end.dy - arrowSize * math.sin(angle + math.pi / 6),
    );
    
    canvas.drawLine(end, p1, paint);
    canvas.drawLine(end, p2, paint);
  }

  void _drawStamp(Canvas canvas, StampElement stamp) {
    final definition = StampLibrary.getDefinition(stamp.stampType);
    final textPainter = TextPainter(
      text: TextSpan(
        text: definition.emoji,
        style: TextStyle(fontSize: stamp.size),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    
    textPainter.paint(
      canvas, 
      Offset(stamp.x - textPainter.width / 2, stamp.y - textPainter.height / 2),
    );
  }

  void _drawSticker(Canvas canvas, StickerElement sticker, {bool isSelected = false}) {
    final definition = StickerLibrary.findById(sticker.stickerId);
    if (definition == null) return;

    final textPainter = TextPainter(
      text: TextSpan(
        text: definition.assetPath,
        style: TextStyle(fontSize: sticker.size * sticker.scale),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    canvas.save();
    canvas.translate(sticker.x, sticker.y);
    if (sticker.rotation != 0) {
      canvas.rotate(sticker.rotation);
    }
    
    final offset = Offset(-textPainter.width / 2, -textPainter.height / 2);

    if (isSelected) {
      final rect = Rect.fromCenter(
        center: Offset.zero, 
        width: textPainter.width + 16, 
        height: textPainter.height + 16,
      );
      
      final glowPaint = Paint()
        ..color = const Color(0xFF6C5CE7).withValues(alpha: 0.15)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(12)), glowPaint);

      final borderPaint = Paint()
        ..color = const Color(0xFF6C5CE7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(12)), borderPaint);
    }

    textPainter.paint(canvas, offset);
    canvas.restore();
  }

  void _drawText(Canvas canvas, TextElement element, {bool isSelected = false}) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: element.text.isEmpty && isSelected ? 'Type something...' : element.text,
        style: TextStyle(
          fontSize: element.size * element.scale,
          color: Color(element.color).withValues(alpha: element.text.isEmpty ? 0.4 : 1.0),
          fontFamily: element.fontFamily,
          fontWeight: element.isBold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      textAlign: TextAlign.values.firstWhere((t) => t.name == element.textAlign),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    canvas.save();
    canvas.translate(element.x, element.y);
    if (element.rotation != 0) {
      canvas.rotate(element.rotation);
    }

    final offset = Offset(-textPainter.width / 2, -textPainter.height / 2);

    if (isSelected) {
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: textPainter.width + 24,
        height: textPainter.height + 16,
      );

      final glowPaint = Paint()
        ..color = const Color(0xFF6C5CE7).withValues(alpha: 0.1)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(12)), glowPaint);

      final borderPaint = Paint()
        ..color = const Color(0xFF6C5CE7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(12)), borderPaint);
    }

    textPainter.paint(canvas, offset);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CanvasPainter oldDelegate) {
    return oldDelegate.elements != elements ||
        oldDelegate.backgroundId != backgroundId ||
        oldDelegate.colorScheme != colorScheme ||
        oldDelegate.currentStroke != currentStroke ||
        oldDelegate.activeShape != activeShape ||
        oldDelegate.currentColor != currentColor ||
        oldDelegate.currentSize != currentSize ||
        oldDelegate.selectedTool != selectedTool ||
        oldDelegate.selectedBrushType != selectedBrushType ||
        oldDelegate.cursorPosition != cursorPosition ||
        oldDelegate.selectedElementId != selectedElementId;
  }
}
