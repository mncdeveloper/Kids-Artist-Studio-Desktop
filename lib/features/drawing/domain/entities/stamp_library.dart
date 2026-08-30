import 'canvas_drawing.dart';

/// Categories for organizing the stamp library (Feature-05B).
enum StampCategory {
  animals,
  nature,
  fun,
  vehicles,
}

/// Metadata for a specific stamp (Feature-05B).
class StampDefinition {
  const StampDefinition({
    required this.type,
    required this.name,
    required this.emoji,
    required this.category,
    this.packId = 'starter',
  });

  final StampType type;
  final String name;
  final String emoji;
  final StampCategory category;
  final String packId;
}

/// A collection of stamps (Feature-05B).
class StampPack {
  const StampPack({
    required this.id,
    required this.name,
    required this.stamps,
  });

  final String id;
  final String name;
  final List<StampType> stamps;
}

/// Central registry for all available stamps in Kids Artist Studio.
abstract final class StampLibrary {
  static const String starterPackId = 'starter';

  static const List<StampDefinition> _catalog = [
    // --- ANIMALS ---
    StampDefinition(type: StampType.dog, name: 'Dog', emoji: '🐶', category: StampCategory.animals),
    StampDefinition(type: StampType.cat, name: 'Cat', emoji: '🐱', category: StampCategory.animals),
    StampDefinition(type: StampType.lion, name: 'Lion', emoji: '🦁', category: StampCategory.animals),
    StampDefinition(type: StampType.elephant, name: 'Elephant', emoji: '🐘', category: StampCategory.animals),
    StampDefinition(type: StampType.giraffe, name: 'Giraffe', emoji: '🦒', category: StampCategory.animals),
    StampDefinition(type: StampType.rabbit, name: 'Rabbit', emoji: '🐰', category: StampCategory.animals),
    StampDefinition(type: StampType.bear, name: 'Bear', emoji: '🐻', category: StampCategory.animals),
    StampDefinition(type: StampType.monkey, name: 'Monkey', emoji: '🐵', category: StampCategory.animals),
    StampDefinition(type: StampType.tiger, name: 'Tiger', emoji: '🐯', category: StampCategory.animals),
    StampDefinition(type: StampType.zebra, name: 'Zebra', emoji: '🦓', category: StampCategory.animals),

    // --- NATURE ---
    StampDefinition(type: StampType.sun, name: 'Sun', emoji: '☀️', category: StampCategory.nature),
    StampDefinition(type: StampType.moon, name: 'Moon', emoji: '🌙', category: StampCategory.nature),
    StampDefinition(type: StampType.cloud, name: 'Cloud', emoji: '☁️', category: StampCategory.nature),
    StampDefinition(type: StampType.tree, name: 'Tree', emoji: '🌳', category: StampCategory.nature),
    StampDefinition(type: StampType.flower, name: 'Flower', emoji: '🌸', category: StampCategory.nature),
    StampDefinition(type: StampType.mountain, name: 'Mountain', emoji: '⛰️', category: StampCategory.nature),
    StampDefinition(type: StampType.leaf, name: 'Leaf', emoji: '🍃', category: StampCategory.nature),
    StampDefinition(type: StampType.mushroom, name: 'Mushroom', emoji: '🍄', category: StampCategory.nature),
    StampDefinition(type: StampType.snowflake, name: 'Snowflake', emoji: '❄️', category: StampCategory.nature),
    StampDefinition(type: StampType.wave, name: 'Wave', emoji: '🌊', category: StampCategory.nature),

    // --- FUN ---
    StampDefinition(type: StampType.star, name: 'Star', emoji: '⭐', category: StampCategory.fun),
    StampDefinition(type: StampType.heart, name: 'Heart', emoji: '❤️', category: StampCategory.fun),
    StampDefinition(type: StampType.butterfly, name: 'Butterfly', emoji: '🦋', category: StampCategory.fun),
    StampDefinition(type: StampType.balloon, name: 'Balloon', emoji: '🎈', category: StampCategory.fun),
    StampDefinition(type: StampType.rainbow, name: 'Rainbow', emoji: '🌈', category: StampCategory.fun),
    StampDefinition(type: StampType.gift, name: 'Gift', emoji: '🎁', category: StampCategory.fun),
    StampDefinition(type: StampType.crown, name: 'Crown', emoji: '👑', category: StampCategory.fun),
    StampDefinition(type: StampType.smiley, name: 'Smiley', emoji: '😊', category: StampCategory.fun),
    StampDefinition(type: StampType.magicWand, name: 'Magic Wand', emoji: '🪄', category: StampCategory.fun),
    StampDefinition(type: StampType.musicNote, name: 'Music', emoji: '🎵', category: StampCategory.fun),
    StampDefinition(type: StampType.sparkle, name: 'Sparkle', emoji: '✨', category: StampCategory.fun),
    StampDefinition(type: StampType.firework, name: 'Firework', emoji: '🎆', category: StampCategory.fun),

    // --- VEHICLES ---
    StampDefinition(type: StampType.car, name: 'Car', emoji: '🚗', category: StampCategory.vehicles),
    StampDefinition(type: StampType.bus, name: 'Bus', emoji: '🚌', category: StampCategory.vehicles),
    StampDefinition(type: StampType.airplane, name: 'Airplane', emoji: '✈️', category: StampCategory.vehicles),
    StampDefinition(type: StampType.train, name: 'Train', emoji: '🚂', category: StampCategory.vehicles),
    StampDefinition(type: StampType.rocket, name: 'Rocket', emoji: '🚀', category: StampCategory.vehicles),
    StampDefinition(type: StampType.helicopter, name: 'Helicopter', emoji: '🚁', category: StampCategory.vehicles),
    StampDefinition(type: StampType.bicycle, name: 'Bicycle', emoji: '🚲', category: StampCategory.vehicles),
    StampDefinition(type: StampType.boat, name: 'Boat', emoji: '⛵', category: StampCategory.vehicles),
  ];

  static List<StampDefinition> get all => _catalog;

  static StampDefinition getDefinition(StampType type) {
    return _catalog.firstWhere((s) => s.type == type);
  }

  static List<StampDefinition> getByCategory(StampCategory category) {
    return _catalog.where((s) => s.category == category).toList();
  }

  static List<StampPack> get packs => [
    StampPack(
      id: starterPackId,
      name: 'Starter',
      stamps: _catalog.map((s) => s.type).toList(),
    ),
  ];
}
