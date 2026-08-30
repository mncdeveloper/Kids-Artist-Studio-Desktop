import 'package:flutter/material.dart';
import '../../../../kds/kds.dart';

enum BackgroundCategory {
  colors,
  gradients,
  nature,
  sky,
  ocean,
  space,
  patterns,
  seasonal,
}

enum BackgroundType {
  color,
  gradient,
  pattern,
}

class BackgroundDefinition {
  const BackgroundDefinition({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    this.color,
    this.gradient,
    this.icon,
  });

  final String id;
  final String name;
  final BackgroundCategory category;
  final BackgroundType type;
  final Color? color;
  final LinearGradient? gradient;
  final String? icon; // Emoji or asset identifier for preview
}

abstract final class BackgroundLibrary {
  static const String defaultId = 'bg_white';

  static const List<BackgroundDefinition> _catalog = [
    // --- COLORS ---
    BackgroundDefinition(id: 'bg_white', name: 'White', category: BackgroundCategory.colors, type: BackgroundType.color, color: Colors.white, icon: '⬜'),
    BackgroundDefinition(id: 'bg_lavender', name: 'Lavender', category: BackgroundCategory.colors, type: BackgroundType.color, color: Color(0xFFE6E6FA), icon: '🪻'),
    BackgroundDefinition(id: 'bg_soft_blue', name: 'Soft Blue', category: BackgroundCategory.colors, type: BackgroundType.color, color: Color(0xFFE0F7FA), icon: '💧'),
    BackgroundDefinition(id: 'bg_soft_mint', name: 'Soft Mint', category: BackgroundCategory.colors, type: BackgroundType.color, color: Color(0xFFF1F8E9), icon: '🌿'),
    BackgroundDefinition(id: 'bg_soft_peach', name: 'Soft Peach', category: BackgroundCategory.colors, type: BackgroundType.color, color: Color(0xFFFFF3E0), icon: '🍑'),
    BackgroundDefinition(id: 'bg_soft_yellow', name: 'Soft Yellow', category: BackgroundCategory.colors, type: BackgroundType.color, color: Color(0xFFFFFDE7), icon: '☀️'),

    // --- GRADIENTS ---
    BackgroundDefinition(id: 'bg_grad_aurora', name: 'Aurora Violet', category: BackgroundCategory.gradients, type: BackgroundType.gradient, gradient: KdsGradients.auroraPurple, icon: '✨'),
    BackgroundDefinition(id: 'bg_grad_ocean', name: 'Ocean Breeze', category: BackgroundCategory.gradients, type: BackgroundType.gradient, gradient: KdsGradients.auroraOcean, icon: '🌊'),
    BackgroundDefinition(id: 'bg_grad_sunset', name: 'Sunset Glow', category: BackgroundCategory.gradients, type: BackgroundType.gradient, gradient: KdsGradients.auroraSunset, icon: '🌅'),
    BackgroundDefinition(id: 'bg_grad_mint', name: 'Mint Sky', category: BackgroundCategory.gradients, type: BackgroundType.gradient, 
      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFA7FFEB), Color(0xFF64FFDA)]), icon: '🍃'),
    BackgroundDefinition(id: 'bg_grad_candy', name: 'Candy Sky', category: BackgroundCategory.gradients, type: BackgroundType.gradient, gradient: KdsGradients.auroraAccent, icon: '🍭'),

    // --- NATURE ---
    BackgroundDefinition(id: 'bg_meadow', name: 'Meadow', category: BackgroundCategory.nature, type: BackgroundType.pattern, icon: '🌱'),
    BackgroundDefinition(id: 'bg_forest', name: 'Forest', category: BackgroundCategory.nature, type: BackgroundType.pattern, icon: '🌲'),
    BackgroundDefinition(id: 'bg_garden', name: 'Garden', category: BackgroundCategory.nature, type: BackgroundType.pattern, icon: '🌻'),
    BackgroundDefinition(id: 'bg_mountain', name: 'Mountain', category: BackgroundCategory.nature, type: BackgroundType.pattern, icon: '⛰️'),
    BackgroundDefinition(id: 'bg_woodland', name: 'Woodland', category: BackgroundCategory.nature, type: BackgroundType.pattern, icon: '🍂'),

    // --- SKY ---
    BackgroundDefinition(id: 'bg_day_sky', name: 'Day Sky', category: BackgroundCategory.sky, type: BackgroundType.pattern, icon: '🌤️'),
    BackgroundDefinition(id: 'bg_sunset_sky', name: 'Sunset Sky', category: BackgroundCategory.sky, type: BackgroundType.pattern, icon: '🌆'),
    BackgroundDefinition(id: 'bg_cloudy_sky', name: 'Cloudy Sky', category: BackgroundCategory.sky, type: BackgroundType.pattern, icon: '☁️'),
    BackgroundDefinition(id: 'bg_rainbow_sky', name: 'Rainbow Sky', category: BackgroundCategory.sky, type: BackgroundType.pattern, icon: '🌈'),
    BackgroundDefinition(id: 'bg_starry_sky', name: 'Starry Sky', category: BackgroundCategory.sky, type: BackgroundType.pattern, icon: '🌃'),

    // --- OCEAN ---
    BackgroundDefinition(id: 'bg_shallow_sea', name: 'Shallow Sea', category: BackgroundCategory.ocean, type: BackgroundType.pattern, icon: '🏖️'),
    BackgroundDefinition(id: 'bg_deep_ocean', name: 'Deep Ocean', category: BackgroundCategory.ocean, type: BackgroundType.pattern, icon: '🐋'),
    BackgroundDefinition(id: 'bg_coral_reef', name: 'Coral Reef', category: BackgroundCategory.ocean, type: BackgroundType.pattern, icon: '🪸'),
    BackgroundDefinition(id: 'bg_beach', name: 'Beach', category: BackgroundCategory.ocean, type: BackgroundType.pattern, icon: '🏝️'),
    BackgroundDefinition(id: 'bg_underwater', name: 'Underwater', category: BackgroundCategory.ocean, type: BackgroundType.pattern, icon: '🫧'),

    // --- SPACE ---
    BackgroundDefinition(id: 'bg_galaxy', name: 'Galaxy', category: BackgroundCategory.space, type: BackgroundType.pattern, icon: '🌌'),
    BackgroundDefinition(id: 'bg_deep_space', name: 'Deep Space', category: BackgroundCategory.space, type: BackgroundType.pattern, icon: '🔭'),
    BackgroundDefinition(id: 'bg_planet_field', name: 'Planet Field', category: BackgroundCategory.space, type: BackgroundType.pattern, icon: '🪐'),
    BackgroundDefinition(id: 'bg_nebula', name: 'Nebula', category: BackgroundCategory.space, type: BackgroundType.pattern, icon: '☁️'),
    BackgroundDefinition(id: 'bg_moonlight', name: 'Moonlight', category: BackgroundCategory.space, type: BackgroundType.pattern, icon: '🌙'),

    // --- PATTERNS ---
    BackgroundDefinition(id: 'bg_polka_dots', name: 'Polka Dots', category: BackgroundCategory.patterns, type: BackgroundType.pattern, icon: '🔴'),
    BackgroundDefinition(id: 'bg_soft_stripes', name: 'Soft Stripes', category: BackgroundCategory.patterns, type: BackgroundType.pattern, icon: '📏'),
    BackgroundDefinition(id: 'bg_stars_pattern', name: 'Stars', category: BackgroundCategory.patterns, type: BackgroundType.pattern, icon: '⭐'),
    BackgroundDefinition(id: 'bg_hearts_pattern', name: 'Hearts', category: BackgroundCategory.patterns, type: BackgroundType.pattern, icon: '❤️'),
    BackgroundDefinition(id: 'bg_confetti', name: 'Confetti', category: BackgroundCategory.patterns, type: BackgroundType.pattern, icon: '🎊'),

    // --- SEASONAL ---
    BackgroundDefinition(id: 'bg_spring', name: 'Spring', category: BackgroundCategory.seasonal, type: BackgroundType.pattern, icon: '🌸'),
    BackgroundDefinition(id: 'bg_summer', name: 'Summer', category: BackgroundCategory.seasonal, type: BackgroundType.pattern, icon: '🍦'),
    BackgroundDefinition(id: 'bg_autumn', name: 'Autumn', category: BackgroundCategory.seasonal, type: BackgroundType.pattern, icon: '🍁'),
    BackgroundDefinition(id: 'bg_winter', name: 'Winter', category: BackgroundCategory.seasonal, type: BackgroundType.pattern, icon: '⛄'),
  ];

  static List<BackgroundDefinition> get all => _catalog;

  static List<BackgroundDefinition> byCategory(BackgroundCategory category) {
    return _catalog.where((b) => b.category == category).toList();
  }

  static BackgroundDefinition findById(String id) {
    return _catalog.firstWhere((b) => b.id == id, orElse: () => _catalog.first);
  }
}
