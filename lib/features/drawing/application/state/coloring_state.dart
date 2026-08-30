import 'package:equatable/equatable.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/coloring_page.dart';

/// State for the Interactive Coloring Workspace (Feature-07D-3).
class ColoringState extends Equatable {
  const ColoringState({
    this.drawing,
    this.definition,
    this.selectedColor = 0xFFFF00FF, // Default Aurora Violet-ish
    this.customColor = 0xFF4A90E2, // Default sky blue custom
    this.undoStack = const [],
    this.redoStack = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.showCompletion = false,
  });

  final CanvasDrawing? drawing;
  final ColoringPageDefinition? definition;
  final int selectedColor;
  final int customColor;
  
  /// History of ColoringPageState for undo.
  final List<ColoringPageState> undoStack;
  final List<ColoringPageState> redoStack;

  final bool isLoading;
  final bool isSaving;
  final bool showCompletion;

  ColoringPageState? get pageState => drawing?.coloringPageState;

  ColoringState copyWith({
    CanvasDrawing? drawing,
    ColoringPageDefinition? definition,
    int? selectedColor,
    int? customColor,
    List<ColoringPageState>? undoStack,
    List<ColoringPageState>? redoStack,
    bool? isLoading,
    bool? isSaving,
    bool? showCompletion,
  }) {
    return ColoringState(
      drawing: drawing ?? this.drawing,
      definition: definition ?? this.definition,
      selectedColor: selectedColor ?? this.selectedColor,
      customColor: customColor ?? this.customColor,
      undoStack: undoStack ?? this.undoStack,
      redoStack: redoStack ?? this.redoStack,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      showCompletion: showCompletion ?? this.showCompletion,
    );
  }

  @override
  List<Object?> get props => [
    drawing, 
    definition, 
    selectedColor, 
    customColor,
    undoStack, 
    redoStack, 
    isLoading, 
    isSaving,
    showCompletion,
  ];
}
