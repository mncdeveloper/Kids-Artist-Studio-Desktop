import 'package:hive/hive.dart';

import '../../../../core/constants/hive_type_ids.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/coloring_page.dart';

/// Hive-persisted representation of [DrawingElement] (Feature-05B).
@HiveType(typeId: HiveTypeIds.drawingRangeStart + 1)
class DrawingElementModel {
  const DrawingElementModel({
    required this.id,
    required this.color,
    required this.size,
    this.strokeTool,
    this.strokePoints,
    this.strokeIsEraser,
    this.strokeBrushType,
    this.shapeType,
    this.startX,
    this.startY,
    this.endX,
    this.endY,
    this.stampType,
    this.stampX,
    this.stampY,
    this.stickerId,
    this.stickerX,
    this.stickerY,
    this.stickerScale,
    this.stickerRotation,
    this.fillPoints,
    this.textValue,
    this.textX,
    this.textY,
    this.textFontFamily,
    this.textIsBold,
    this.textTextAlign,
    this.textScale,
    this.textRotation,
  });

  factory DrawingElementModel.fromEntity(DrawingElement element) {
    if (element is StrokeElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        strokeTool: element.tool,
        strokePoints: element.points,
        strokeIsEraser: element.isEraser,
        strokeBrushType: element.brushType.name,
      );
    } else if (element is ShapeElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        shapeType: element.type.name,
        startX: element.startX,
        startY: element.startY,
        endX: element.endX,
        endY: element.endY,
      );
    } else if (element is StampElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        stampType: element.stampType.name,
        stampX: element.x,
        stampY: element.y,
      );
    } else if (element is StickerElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        stickerId: element.stickerId,
        stickerX: element.x,
        stickerY: element.y,
        stickerScale: element.scale,
        stickerRotation: element.rotation,
      );
    } else if (element is FillElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        fillPoints: element.points,
      );
    } else if (element is TextElement) {
      return DrawingElementModel(
        id: element.id,
        color: element.color,
        size: element.size,
        textValue: element.text,
        textX: element.x,
        textY: element.y,
        textFontFamily: element.fontFamily,
        textIsBold: element.isBold,
        textTextAlign: element.textAlign,
        textScale: element.scale,
        textRotation: element.rotation,
      );
    }
    throw UnsupportedError('Unknown element type: ${element.runtimeType}');
  }

  @HiveField(0)
  final String id;
  @HiveField(1)
  final int color;
  @HiveField(2)
  final double size;

  // Stroke fields
  @HiveField(3)
  final String? strokeTool;
  @HiveField(4)
  final List<double>? strokePoints;
  @HiveField(5)
  final bool? strokeIsEraser;
  @HiveField(11)
  final String? strokeBrushType;

  // Shape fields
  @HiveField(6)
  final String? shapeType;
  @HiveField(7)
  final double? startX;
  @HiveField(8)
  final double? startY;
  @HiveField(9)
  final double? endX;
  @HiveField(10)
  final double? endY;

  // Stamp fields (Feature-05A)
  @HiveField(12)
  final String? stampType;
  @HiveField(13)
  final double? stampX;
  @HiveField(14)
  final double? stampY;

  // Sticker fields (Feature-06B)
  @HiveField(15)
  final String? stickerId;
  @HiveField(16)
  final double? stickerX;
  @HiveField(17)
  final double? stickerY;
  @HiveField(18)
  final double? stickerScale;
  @HiveField(19)
  final double? stickerRotation;

  // Fill fields (Feature-07B)
  @HiveField(20)
  final List<double>? fillPoints;

  // Text fields (Feature-07C)
  @HiveField(21)
  final String? textValue;
  @HiveField(22)
  final double? textX;
  @HiveField(23)
  final double? textY;
  @HiveField(24)
  final String? textFontFamily;
  @HiveField(25)
  final bool? textIsBold;
  @HiveField(26)
  final String? textTextAlign;
  @HiveField(27)
  final double? textScale;
  @HiveField(28)
  final double? textRotation;

  DrawingElement toEntity() {
    if (shapeType != null) {
      return ShapeElement(
        id: id,
        color: color,
        size: size,
        type: ShapeType.values.firstWhere((e) => e.name == shapeType),
        startX: startX!,
        startY: startY!,
        endX: endX!,
        endY: endY!,
      );
    } else if (stampType != null) {
      return StampElement(
        id: id,
        color: color,
        size: size,
        stampType: StampType.values.firstWhere((e) => e.name == stampType),
        x: stampX!,
        y: stampY!,
      );
    } else if (stickerId != null) {
      return StickerElement(
        id: id,
        color: color,
        size: size,
        stickerId: stickerId!,
        x: stickerX!,
        y: stickerY!,
        scale: stickerScale ?? 1.0,
        rotation: stickerRotation ?? 0.0,
      );
    } else if (textValue != null) {
      return TextElement(
        id: id,
        color: color,
        size: size,
        text: textValue!,
        x: textX!,
        y: textY!,
        fontFamily: textFontFamily ?? 'Nunito',
        isBold: textIsBold ?? false,
        textAlign: textTextAlign ?? 'center',
        scale: textScale ?? 1.0,
        rotation: textRotation ?? 0.0,
      );
    } else if (fillPoints != null) {
      return FillElement(
        id: id,
        color: color,
        size: size,
        points: fillPoints!,
      );
    } else {
      return StrokeElement(
        id: id,
        color: color,
        size: size,
        tool: strokeTool!,
        points: strokePoints!,
        isEraser: strokeIsEraser ?? false,
        brushType: strokeBrushType != null
            ? BrushType.values.firstWhere((e) => e.name == strokeBrushType)
            : BrushType.pencil,
      );
    }
  }
}

/// Hive-persisted representation of [ColoringPageState] (Feature-07D).
@HiveType(typeId: HiveTypeIds.drawingRangeStart + 2)
class ColoringPageStateModel {
  const ColoringPageStateModel({
    required this.pageId,
    required this.regionColors,
    this.updatedAt,
  });

  factory ColoringPageStateModel.fromEntity(ColoringPageState state) =>
      ColoringPageStateModel(
        pageId: state.pageId,
        regionColors: state.regionColors,
        updatedAt: state.updatedAt?.millisecondsSinceEpoch,
      );

  @HiveField(0)
  final String pageId;

  @HiveField(1)
  final Map<String, int> regionColors;

  @HiveField(2)
  final int? updatedAt;

  ColoringPageState toEntity() => ColoringPageState(
        pageId: pageId,
        regionColors: Map<String, int>.from(regionColors),
        updatedAt: updatedAt != null ? DateTime.fromMillisecondsSinceEpoch(updatedAt!) : null,
      );
}

/// Hive-persisted representation of [CanvasDrawing] (Feature-03).
@HiveType(typeId: HiveTypeIds.drawingRangeStart)
class CanvasDrawingModel {
  const CanvasDrawingModel({
    required this.artworkId,
    required this.updatedAt,
    required this.elements,
    this.sourceArtworkId,
    this.backgroundId = 'bg_white',
    this.coloringPageState,
  });

  factory CanvasDrawingModel.fromEntity(CanvasDrawing canvas) =>
      CanvasDrawingModel(
        artworkId: canvas.artworkId,
        updatedAt: canvas.updatedAt.millisecondsSinceEpoch,
        elements: canvas.elements.map(DrawingElementModel.fromEntity).toList(),
        sourceArtworkId: canvas.sourceArtworkId,
        backgroundId: canvas.backgroundId,
        coloringPageState: canvas.coloringPageState != null 
            ? ColoringPageStateModel.fromEntity(canvas.coloringPageState!)
            : null,
      );

  @HiveField(0)
  final String artworkId;

  @HiveField(1)
  final int updatedAt;

  @HiveField(2)
  final List<DrawingElementModel> elements;

  @HiveField(3)
  final String? sourceArtworkId;

  @HiveField(4)
  final String? backgroundId;

  @HiveField(5)
  final ColoringPageStateModel? coloringPageState;

  CanvasDrawing toEntity() => CanvasDrawing(
        artworkId: artworkId,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
        elements: elements.map((e) => e.toEntity()).toList(),
        sourceArtworkId: sourceArtworkId,
        backgroundId: backgroundId ?? 'bg_white',
        coloringPageState: coloringPageState?.toEntity(),
      );
}

/// Hand-written adapters for Drawing feature models.
class DrawingElementModelAdapter extends TypeAdapter<DrawingElementModel> {
  @override
  final int typeId = HiveTypeIds.drawingRangeStart + 1;

  @override
  DrawingElementModel read(BinaryReader reader) => DrawingElementModel(
        id: reader.readString(),
        color: reader.readInt(),
        size: reader.readDouble(),
        strokeTool: reader.readStringOrNull(),
        strokePoints: reader.readDoubleListOrNull(),
        strokeIsEraser: reader.readBoolOrNull(),
        shapeType: reader.readStringOrNull(),
        startX: reader.readDoubleOrNull(),
        startY: reader.readDoubleOrNull(),
        endX: reader.readDoubleOrNull(),
        endY: reader.readDoubleOrNull(),
        strokeBrushType: reader.readStringOrNull(),
        stampType: reader.readStringOrNull(),
        stampX: reader.readDoubleOrNull(),
        stampY: reader.readDoubleOrNull(),
        stickerId: reader.readStringOrNull(),
        stickerX: reader.readDoubleOrNull(),
        stickerY: reader.readDoubleOrNull(),
        stickerScale: reader.readDoubleOrNull(),
        stickerRotation: reader.readDoubleOrNull(),
        fillPoints: reader.readDoubleListOrNull(),
        textValue: reader.readStringOrNull(),
        textX: reader.readDoubleOrNull(),
        textY: reader.readDoubleOrNull(),
        textFontFamily: reader.readStringOrNull(),
        textIsBold: reader.readBoolOrNull(),
        textTextAlign: reader.readStringOrNull(),
        textScale: reader.readDoubleOrNull(),
        textRotation: reader.readDoubleOrNull(),
      );

  @override
  void write(BinaryWriter writer, DrawingElementModel obj) {
    writer.writeString(obj.id);
    writer.writeInt(obj.color);
    writer.writeDouble(obj.size);
    writer.writeStringOrNull(obj.strokeTool);
    writer.writeDoubleListOrNull(obj.strokePoints);
    writer.writeBoolOrNull(obj.strokeIsEraser);
    writer.writeStringOrNull(obj.shapeType);
    writer.writeDoubleOrNull(obj.startX);
    writer.writeDoubleOrNull(obj.startY);
    writer.writeDoubleOrNull(obj.endX);
    writer.writeDoubleOrNull(obj.endY);
    writer.writeStringOrNull(obj.strokeBrushType);
    writer.writeStringOrNull(obj.stampType);
    writer.writeDoubleOrNull(obj.stampX);
    writer.writeDoubleOrNull(obj.stampY);
    writer.writeStringOrNull(obj.stickerId);
    writer.writeDoubleOrNull(obj.stickerX);
    writer.writeDoubleOrNull(obj.stickerY);
    writer.writeDoubleOrNull(obj.stickerScale);
    writer.writeDoubleOrNull(obj.stickerRotation);
    writer.writeDoubleListOrNull(obj.fillPoints);
    writer.writeStringOrNull(obj.textValue);
    writer.writeDoubleOrNull(obj.textX);
    writer.writeDoubleOrNull(obj.textY);
    writer.writeStringOrNull(obj.textFontFamily);
    writer.writeBoolOrNull(obj.textIsBold);
    writer.writeStringOrNull(obj.textTextAlign);
    writer.writeDoubleOrNull(obj.textScale);
    writer.writeDoubleOrNull(obj.textRotation);
  }
}

class ColoringPageStateModelAdapter extends TypeAdapter<ColoringPageStateModel> {
  @override
  final int typeId = HiveTypeIds.drawingRangeStart + 2;

  @override
  ColoringPageStateModel read(BinaryReader reader) => ColoringPageStateModel(
        pageId: reader.readString(),
        regionColors: reader.readMap().cast<String, int>(),
        updatedAt: reader.readIntOrNull(),
      );

  @override
  void write(BinaryWriter writer, ColoringPageStateModel obj) {
    writer.writeString(obj.pageId);
    writer.writeMap(obj.regionColors);
    writer.writeIntOrNull(obj.updatedAt);
  }
}

class CanvasDrawingModelAdapter extends TypeAdapter<CanvasDrawingModel> {
  @override
  final int typeId = HiveTypeIds.drawingRangeStart;

  @override
  CanvasDrawingModel read(BinaryReader reader) => CanvasDrawingModel(
        artworkId: reader.readString(),
        updatedAt: reader.readInt(),
        elements: reader.readList().cast<DrawingElementModel>(),
        sourceArtworkId: reader.readStringOrNull(),
        backgroundId: reader.readStringOrNull(),
        coloringPageState: reader.readColoringPageStateOrNull(),
      );

  @override
  void write(BinaryWriter writer, CanvasDrawingModel obj) {
    writer.writeString(obj.artworkId);
    writer.writeInt(obj.updatedAt);
    writer.writeList(obj.elements);
    writer.writeStringOrNull(obj.sourceArtworkId);
    writer.writeStringOrNull(obj.backgroundId);
    writer.writeColoringPageStateOrNull(obj.coloringPageState);
  }
}

extension on BinaryReader {
  String? readStringOrNull() {
    final hasValue = readBool();
    return hasValue ? readString() : null;
  }

  bool? readBoolOrNull() {
    final hasValue = readBool();
    return hasValue ? readBool() : null;
  }

  double? readDoubleOrNull() {
    final hasValue = readBool();
    return hasValue ? readDouble() : null;
  }

  int? readIntOrNull() {
    final hasValue = readBool();
    return hasValue ? readInt() : null;
  }

  List<double>? readDoubleListOrNull() {
    final hasValue = readBool();
    return hasValue ? readDoubleList().toList() : null;
  }

  ColoringPageStateModel? readColoringPageStateOrNull() {
    final hasValue = readBool();
    return hasValue ? (this as BinaryReader).read() as ColoringPageStateModel : null;
  }
}

extension on BinaryWriter {
  void writeStringOrNull(String? value) {
    writeBool(value != null);
    if (value != null) writeString(value);
  }

  void writeBoolOrNull(bool? value) {
    writeBool(value != null);
    if (value != null) writeBool(value!);
  }

  void writeDoubleOrNull(double? value) {
    writeBool(value != null);
    if (value != null) writeDouble(value);
  }

  void writeIntOrNull(int? value) {
    writeBool(value != null);
    if (value != null) writeInt(value);
  }

  void writeDoubleListOrNull(List<double>? value) {
    writeBool(value != null);
    if (value != null) writeDoubleList(value);
  }

  void writeColoringPageStateOrNull(ColoringPageStateModel? value) {
    writeBool(value != null);
    if (value != null) write(value);
  }
}
