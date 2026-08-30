import 'package:equatable/equatable.dart';

/// Available categories for Coloring Pages (Feature-07D).
enum ColoringCategory {
  animals,
  birds,
  dinosaurs,
  vehicles,
  nature,
  space,
  food,
  holidays,
  objects,
  other,
}

/// Types of drawing commands for region geometry.
enum GeometryCommandType {
  moveTo,
  lineTo,
  quadraticBezierTo,
  cubicBezierTo,
  close,
}

/// A serializable geometry command using normalized coordinates (0.0 - 1.0).
class GeometryCommand extends Equatable {
  const GeometryCommand({
    required this.type,
    this.points = const [],
  });

  factory GeometryCommand.fromMap(Map<String, dynamic> map) {
    return GeometryCommand(
      type: GeometryCommandType.values.firstWhere((e) => e.name == map['type'] as String),
      points: (map['points'] as List).cast<double>(),
    );
  }

  final GeometryCommandType type;
  
  /// Normalized coordinates [x1, y1, x2, y2, ...].
  final List<double> points;

  Map<String, dynamic> toMap() => {
    'type': type.name,
    'points': points,
  };

  @override
  List<Object?> get props => [type, points];
}

/// Definition of an independently colorable region (Feature-07D).
class ColoringRegion extends Equatable {
  const ColoringRegion({
    required this.id,
    this.displayName,
    required this.commands,
    this.defaultColor = 0xFFFFFFFF, // White
  });

  factory ColoringRegion.fromMap(Map<String, dynamic> map) {
    return ColoringRegion(
      id: map['id'] as String,
      displayName: map['displayName'] as String?,
      commands: (map['commands'] as List).map((c) => GeometryCommand.fromMap(c as Map<String, dynamic>)).toList(),
      defaultColor: map['defaultColor'] as int? ?? 0xFFFFFFFF,
    );
  }

  final String id;
  final String? displayName;
  
  /// Geometry commands to construct the path.
  final List<GeometryCommand> commands;
  
  /// The initial color of the region.
  final int defaultColor;

  Map<String, dynamic> toMap() => {
    'id': id,
    'displayName': displayName,
    'commands': commands.map((c) => c.toMap()).toList(),
    'defaultColor': defaultColor,
  };

  @override
  List<Object?> get props => [id, displayName, commands, defaultColor];
}

/// Immutable template for a Coloring Page (Feature-07D).
class ColoringPageDefinition extends Equatable {
  const ColoringPageDefinition({
    required this.id,
    required this.displayName,
    required this.category,
    required this.thumbnailId,
    this.regions = const [],
    this.version = 1,
    this.rasterPath,
  });

  factory ColoringPageDefinition.fromMap(Map<String, dynamic> map) {
    return ColoringPageDefinition(
      id: map['id'] as String,
      displayName: map['displayName'] as String,
      category: ColoringCategory.values.firstWhere((e) => e.name == map['category'] as String),
      thumbnailId: map['thumbnailId'] as String,
      regions: (map['regions'] as List?)?.map((r) => ColoringRegion.fromMap(r as Map<String, dynamic>)).toList() ?? [],
      version: map['version'] as int? ?? 1,
      rasterPath: map['rasterPath'] as String?,
    );
  }

  final String id;
  final String displayName;
  final ColoringCategory category;
  final String thumbnailId;
  final List<ColoringRegion> regions;
  final int version;
  
  /// Path to the raster line-art (PNG) if this is a raster-based page (Feature-07D-4-FIX).
  final String? rasterPath;

  Map<String, dynamic> toMap() => {
    'id': id,
    'displayName': displayName,
    'category': category.name,
    'thumbnailId': thumbnailId,
    'regions': regions.map((r) => r.toMap()).toList(),
    'version': version,
    'rasterPath': rasterPath,
  };

  @override
  List<Object?> get props => [id, displayName, category, thumbnailId, regions, version, rasterPath];
}

/// User's specific coloring progress for a page (Feature-07D).
class ColoringPageState extends Equatable {
  const ColoringPageState({
    required this.pageId,
    required this.regionColors,
    this.updatedAt,
  });

  /// Identifier of the [ColoringPageDefinition].
  final String pageId;

  /// Map of regionId to ARGB color integer.
  final Map<String, int> regionColors;

  final DateTime? updatedAt;

  ColoringPageState copyWith({
    Map<String, int>? regionColors,
    DateTime? updatedAt,
  }) {
    return ColoringPageState(
      pageId: pageId,
      regionColors: regionColors ?? this.regionColors,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [pageId, regionColors, updatedAt];
}
