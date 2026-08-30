import 'package:equatable/equatable.dart';

/// Represents a color in the professional palette (Feature-05.3).
class PaletteColor extends Equatable {
  const PaletteColor({
    required this.name,
    required this.value,
    this.isCustom = false,
  });

  /// User-friendly name for tooltips (e.g. "Crimson Red").
  final String name;

  /// The ARGB integer value.
  final int value;

  /// True if this is a user-defined custom color.
  final bool isCustom;

  @override
  List<Object?> get props => [name, value, isCustom];
}

/// The production-quality color palette definition.
abstract final class DrawingPalette {
  static const List<PaletteColor> row1 = [
    PaletteColor(name: 'Black', value: 0xFF000000),
    PaletteColor(name: 'White', value: 0xFFFFFFFF),
    PaletteColor(name: 'Grey', value: 0xFF9E9E9E),
    PaletteColor(name: 'Brown', value: 0xFF795548),
    PaletteColor(name: 'Red', value: 0xFFF44336),
    PaletteColor(name: 'Pink', value: 0xFFE91E63),
    PaletteColor(name: 'Orange', value: 0xFFFF9800),
    PaletteColor(name: 'Yellow', value: 0xFFFFEB3B),
  ];

  static const List<PaletteColor> row2 = [
    PaletteColor(name: 'Lime', value: 0xFFCDDC39),
    PaletteColor(name: 'Green', value: 0xFF4CAF50),
    PaletteColor(name: 'Teal', value: 0xFF009688),
    PaletteColor(name: 'Cyan', value: 0xFF00BCD4),
    PaletteColor(name: 'Blue', value: 0xFF2196F3),
    PaletteColor(name: 'Indigo', value: 0xFF3F51B5),
    PaletteColor(name: 'Purple', value: 0xFF9C27B0),
    PaletteColor(name: 'Custom', value: 0xFF607D8B, isCustom: true), // Placeholder
  ];

  static List<PaletteColor> get all => [...row1, ...row2];
}
