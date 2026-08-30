import 'package:equatable/equatable.dart';
import 'coloring_page.dart';

/// Available shape types for the Shapes Tool (Feature-05B).
enum ShapeType {
  line,
  rectangle,
  circle,
  triangle,
  star,
  heart,
  arrow,
}

/// Available brush types for the Brush Engine (Feature-04A).
enum BrushType {
  pencil,
  marker,
  crayon,
  paintBrush,
  neon,
}

/// Available stamp types for the Stamp Tool (Feature-05A).
enum StampType {
  // Animals
  dog,
  cat,
  lion,
  elephant,
  giraffe,
  rabbit,
  bear,
  monkey,
  tiger,
  zebra,

  // Nature
  sun,
  moon,
  cloud,
  tree,
  flower,
  mountain,
  leaf,
  mushroom,
  snowflake,
  wave,

  // Fun
  star,
  heart,
  butterfly,
  balloon,
  rainbow,
  gift,
  crown,
  smiley,
  magicWand,
  musicNote,
  sparkle,
  firework,

  // Vehicles
  car,
  bus,
  airplane,
  train,
  rocket,
  helicopter,
  bicycle,
  boat,
}

/// Available drawing tools for the workspace (Feature-05.1).
enum DrawingTool { brush, eraser, shapes, stamps, stickers, background, fill, text }

/// Base class for any visual element on the canvas (Feature-05B).
sealed class DrawingElement extends Equatable {
  const DrawingElement({
    required this.id,
    required this.color,
    required this.size,
  });

  final String id;
  final int color;
  final double size;

  @override
  List<Object?> get props => [id, color, size];
}

/// A creative text object (Feature-07C).
class TextElement extends DrawingElement {
  const TextElement({
    required super.id,
    required super.color,
    required super.size, // Initial font size
    required this.text,
    required this.x,
    required this.y,
    this.fontFamily = 'Nunito',
    this.isBold = false,
    this.textAlign = 'center',
    this.scale = 1.0,
    this.rotation = 0.0,
  });

  final String text;
  final double x;
  final double y;
  final String fontFamily;
  final bool isBold;
  final String textAlign; // 'left', 'center', 'right'
  final double scale;
  final double rotation;

  @override
  List<Object?> get props => [
        ...super.props,
        text,
        x,
        y,
        fontFamily,
        isBold,
        textAlign,
        scale,
        rotation,
      ];
}

/// A region filled with color (Feature-07B).
class FillElement extends DrawingElement {
  const FillElement({
    required super.id,
    required super.color,
    required super.size, // Used for 'seed' or metadata
    required this.points,
  });

  /// The boundary points of the filled region.
  final List<double> points;

  @override
  List<Object?> get props => [...super.props, points];
}

/// A freehand stroke (formerly StrokeData).
class StrokeElement extends DrawingElement {
  const StrokeElement({
    required super.id,
    required super.color,
    required super.size,
    required this.tool,
    required this.points,
    this.brushType = BrushType.pencil,
    this.isEraser = false,
  });

  /// Tool identifier (e.g. `brush`, `marker`).
  final String tool;

  /// Ordered offset list, [x, y] pairs.
  final List<double> points;

  /// Style of the brush used (Feature-04A).
  final BrushType brushType;

  /// True if this stroke represents an erasing action.
  final bool isEraser;

  @override
  List<Object?> get props => [...super.props, tool, points, brushType, isEraser];
}

/// A geometric shape element (Feature-05B).
class ShapeElement extends DrawingElement {
  const ShapeElement({
    required super.id,
    required super.color,
    required super.size,
    required this.type,
    required this.startX,
    required this.startY,
    required this.endX,
    required this.endY,
  });

  final ShapeType type;
  final double startX;
  final double startY;
  final double endX;
  final double endY;

  @override
  List<Object?> get props => [...super.props, type, startX, startY, endX, endY];
}

/// A placed stamp element (Feature-05A).
class StampElement extends DrawingElement {
  const StampElement({
    required super.id,
    required super.color, // Color can be used as a tint in future versions
    required super.size,
    required this.stampType,
    required this.x,
    required this.y,
  });

  final StampType stampType;
  final double x;
  final double y;

  @override
  List<Object?> get props => [...super.props, stampType, x, y];
}

/// A placed sticker element (Feature-06B).
class StickerElement extends DrawingElement {
  const StickerElement({
    required super.id,
    required super.color, // Color could be a tint in future
    required super.size,
    required this.stickerId,
    required this.x,
    required this.y,
    this.scale = 1.0,
    this.rotation = 0.0,
  });

  final String stickerId;
  final double x;
  final double y;
  final double scale;
  final double rotation;

  @override
  List<Object?> get props => [...super.props, stickerId, x, y, scale, rotation];
}

/// A saved canvas document — the artwork payload (ETS-10 contract).
class CanvasDrawing extends Equatable {
  const CanvasDrawing({
    required this.artworkId,
    required this.updatedAt,
    this.elements = const [],
    this.sourceArtworkId,
    this.backgroundId = 'bg_white',
    this.coloringPageState,
  });

  /// The artwork this canvas belongs to (UUID, matches Gallery metadata).
  final String artworkId;

  /// The ID of the original Gallery artwork this canvas was derived from.
  /// Used to restore editing context for auto-saved drafts.
  final String? sourceArtworkId;

  /// Last modified time.
  final DateTime updatedAt;

  /// The visual elements on the canvas.
  final List<DrawingElement> elements;

  /// The background identifier (Feature-07A).
  final String backgroundId;

  /// Active coloring page progress (Feature-07D).
  final ColoringPageState? coloringPageState;

  @override
  List<Object?> get props => [
        artworkId,
        updatedAt,
        elements,
        sourceArtworkId,
        backgroundId,
        coloringPageState,
      ];
}
