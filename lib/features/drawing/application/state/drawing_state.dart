import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/canvas_drawing.dart';

export '../../domain/entities/canvas_drawing.dart' show DrawingTool;

/// Mode of the drawing session (Feature-07D-5B).
enum DrawingMode { newDrawing, editExisting }

/// Navigation origin for the drawing session (Release 1).
enum DrawingNavigationOrigin { studio, gallery }

/// Presentation state for the Drawing Workspace (Feature-03).
class DrawingState extends Equatable {
  const DrawingState({
    this.canvas,
    this.originalArtworkId,
    this.title = 'Draw',
    this.mode = DrawingMode.newDrawing,
    this.navigationOrigin = DrawingNavigationOrigin.studio,
    this.isDirty = false,
    this.undoStack = const [],
    this.redoStack = const [],
    this.selectedColor = 0xFF000000,
    this.selectedSize = 4.0,
    this.selectedTool = DrawingTool.brush,
    this.selectedBrushType = BrushType.pencil,
    this.selectedShape = ShapeType.rectangle,
    this.selectedStamp = StampType.dog,
    this.selectedStickerId = 'stk_puppy',
    this.selectedStickerPackId = 'favorites',
    this.selectedBackgroundId = 'bg_white',
    this.selectedFontFamily = 'Nunito',
    this.selectedFontSize = 42.0,
    this.selectedTextAlign = 'center',
    this.isBold = false,
    this.editingTextId,
    this.favoriteStickerIds = const {},
    this.recentStickerIds = const [],
    this.selectedElementId,
    this.isToolPanelExpanded = false,
    this.activeShape,
    this.customColor = 0xFF607D8B,
    this.isLoading = false,
    this.isSaving = false,
    this.error,
  });

  final CanvasDrawing? canvas;
  final String? originalArtworkId;
  final String title;
  final DrawingMode mode;
  final DrawingNavigationOrigin navigationOrigin;
  final bool isDirty;
  final List<CanvasDrawing> undoStack;
  final List<CanvasDrawing> redoStack;
  final int selectedColor;
  final double selectedSize;
  final DrawingTool selectedTool;
  final BrushType selectedBrushType;
  final ShapeType selectedShape;
  final StampType selectedStamp;
  final String selectedStickerId;
  final String selectedStickerPackId;
  final Set<String> favoriteStickerIds;
  final List<String> recentStickerIds;
  final String selectedBackgroundId;
  final String selectedFontFamily;
  final double selectedFontSize;
  final String selectedTextAlign;
  final bool isBold;
  final String? editingTextId;
  final String? selectedElementId;
  final bool isToolPanelExpanded;
  final ShapeElement? activeShape;
  final int customColor;
  final bool isLoading;
  final bool isSaving;
  final Failure? error;

  bool get hasError => error != null;

  factory DrawingState.initial() => const DrawingState(isLoading: true);

  DrawingState copyWith({
    CanvasDrawing? canvas,
    String? originalArtworkId,
    String? title,
    DrawingMode? mode,
    DrawingNavigationOrigin? navigationOrigin,
    bool? isDirty,
    List<CanvasDrawing>? undoStack,
    List<CanvasDrawing>? redoStack,
    int? selectedColor,
    double? selectedSize,
    DrawingTool? selectedTool,
    BrushType? selectedBrushType,
    ShapeType? selectedShape,
    StampType? selectedStamp,
    String? selectedStickerId,
    String? selectedStickerPackId,
    Set<String>? favoriteStickerIds,
    List<String>? recentStickerIds,
    String? selectedBackgroundId,
    String? selectedFontFamily,
    double? selectedFontSize,
    String? selectedTextAlign,
    bool? isBold,
    String? editingTextId,
    String? selectedElementId,
    bool? isToolPanelExpanded,
    ShapeElement? activeShape,
    int? customColor,
    bool? isLoading,
    bool? isSaving,
    Failure? error,
    bool clearError = false,
    bool clearOriginalId = false,
    bool clearActiveShape = false,
    bool clearSelection = false,
    bool clearEditingTextId = false,
  }) {
    return DrawingState(
      canvas: canvas ?? this.canvas,
      originalArtworkId: clearOriginalId ? null : (originalArtworkId ?? this.originalArtworkId),
      title: title ?? this.title,
      mode: mode ?? this.mode,
      navigationOrigin: navigationOrigin ?? this.navigationOrigin,
      isDirty: isDirty ?? this.isDirty,
      undoStack: undoStack ?? this.undoStack,
      redoStack: redoStack ?? this.redoStack,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedTool: selectedTool ?? this.selectedTool,
      selectedBrushType: selectedBrushType ?? this.selectedBrushType,
      selectedShape: selectedShape ?? this.selectedShape,
      selectedStamp: selectedStamp ?? this.selectedStamp,
      selectedStickerId: selectedStickerId ?? this.selectedStickerId,
      selectedStickerPackId: selectedStickerPackId ?? this.selectedStickerPackId,
      favoriteStickerIds: favoriteStickerIds ?? this.favoriteStickerIds,
      recentStickerIds: recentStickerIds ?? this.recentStickerIds,
      selectedBackgroundId: selectedBackgroundId ?? this.selectedBackgroundId,
      selectedFontFamily: selectedFontFamily ?? this.selectedFontFamily,
      selectedFontSize: selectedFontSize ?? this.selectedFontSize,
      selectedTextAlign: selectedTextAlign ?? this.selectedTextAlign,
      isBold: isBold ?? this.isBold,
      editingTextId: clearEditingTextId ? null : (editingTextId ?? this.editingTextId),
      selectedElementId: clearSelection ? null : (selectedElementId ?? this.selectedElementId),
      isToolPanelExpanded: isToolPanelExpanded ?? this.isToolPanelExpanded,
      activeShape: clearActiveShape ? null : (activeShape ?? this.activeShape),
      customColor: customColor ?? this.customColor,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
        canvas,
        originalArtworkId,
        title,
        mode,
        navigationOrigin,
        isDirty,
        undoStack,
        redoStack,
        selectedColor,
        selectedSize,
        selectedTool,
        selectedBrushType,
        selectedShape,
        selectedStamp,
        selectedStickerId,
        selectedStickerPackId,
        favoriteStickerIds,
        recentStickerIds,
        selectedBackgroundId,
        selectedFontFamily,
        selectedFontSize,
        selectedTextAlign,
        isBold,
        editingTextId,
        selectedElementId,
        isToolPanelExpanded,
        activeShape,
        customColor,
        isLoading,
        isSaving,
        error,
      ];
}
