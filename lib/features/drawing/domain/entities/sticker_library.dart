import 'package:equatable/equatable.dart';

/// Categories for organizing the sticker library (Feature-06A).
enum StickerCategory {
  animals,
  nature,
  fun,
  food,
  fantasy,
  space,
  dinosaurs,
  ocean,
  holiday,
}

/// Available sticker types (Feature-06A/D).
enum StickerType {
  // --- Starter Pack ---
  puppy,
  kitten,
  bunny,
  panda,
  bear,
  lion,
  monkey,
  butterfly,
  rainbow,
  sun,
  cloud,
  flower,
  tree,
  leaf,
  mushroom,
  snowflake,
  heart,
  star,
  smile,
  balloon,
  gift,
  crown,
  sparkle,
  musicNote,
  apple,
  iceCream,
  cupcake,
  donut,
  pizza,
  watermelon,
  unicorn,
  magicWand,
  fairy,
  castle,
  treasureChest,
  planet,
  moon,
  astronaut,
  ufo,
  comet,

  // --- Space Pack ---
  spaceAlien,
  spaceSaturn,
  spaceEarth,
  spaceMars,
  spaceGalaxy,
  spaceSpaceship,
  spaceHelmet,
  spaceSatellite,
  spaceAsteroid,
  spaceTelescope,
  spaceShootingStar,
  spaceRover,
  spaceRocket,
  spaceSun,
  spaceMoonFull,
  spaceStarGold,
  spaceNebula,
  spaceBlackHole,
  spaceConstellation,
  spaceUfoGreen,

  // --- Dinosaur Pack ---
  dinoTRex,
  dinoTriceratops,
  dinoStegosaurus,
  dinoBrontosaurus,
  dinoVelociraptor,
  dinoPterodactyl,
  dinoBrachiosaurus,
  dinoAnkylosaurus,
  dinoSpinosaurus,
  dinoEgg,
  dinoBaby,
  dinoFootprint,
  dinoFossil,
  dinoVolcano,
  dinoBone,
  dinoHat,
  dinoEggNest,
  dinoFlying,
  dinoLandscape,
  dinoFriendly,

  // --- Fantasy Pack ---
  fantDragon,
  fantWizard,
  fantPotion,
  fantKnight,
  fantPrincess,
  fantFairyWings,
  fantWizardHat,
  fantCrystal,
  fantPegasus,
  fantEnchantedTree,
  fantUnicornPink,
  fantMagicWandGlow,
  fantFairyDust,
  fantCastleCloud,
  fantTreasureGold,
  fantRainbowGold,
  fantMagicStar,
  fantMermaid,
  fantPhoenix,
  fantGenieLamp,

  // --- Ocean Pack ---
  oceanDolphin,
  oceanWhale,
  oceanShark,
  oceanOctopus,
  oceanTurtle,
  oceanSeahorse,
  oceanJellyfish,
  oceanCrab,
  oceanStarfish,
  oceanFish,
  oceanCoral,
  oceanSeashell,
  oceanSubmarine,
  oceanLighthouse,
  oceanSailboat,
  oceanIsland,
  oceanBubble,
  oceanWave,
  oceanAnchor,
  oceanPenguin,

  // --- Holiday Pack ---
  hollChristmasTree,
  hollSanta,
  hollSnowman,
  hollCandyCane,
  hollReindeer,
  hollChristmasBell,
  hollHolidayStar,
  hollPumpkin,
  hollPartyHat,
  hollBirthdayCake,
  hollConfetti,
  hollFirework,
  hollCelebrationStar,
  hollPresentBow,
  hollHolidayLights,
  hollFestiveOrnament,
  hollHeartRed,
  hollBalloonBlue,
  hollGiftBox,
  hollSparkler,
}

/// Metadata for a specific sticker (Feature-06A).
class StickerDefinition extends Equatable {
  const StickerDefinition({
    required this.id,
    required this.type,
    required this.name,
    required this.assetPath, // Local asset or emoji representation
    required this.category,
    this.packId = 'starter',
  });

  final String id;
  final StickerType type;
  final String name;
  final String assetPath;
  final StickerCategory category;
  final String packId;

  @override
  List<Object?> get props => [id, type, name, assetPath, category, packId];
}

/// A collection of stickers (Feature-06A).
class StickerPack extends Equatable {
  const StickerPack({
    required this.id,
    required this.name,
    required this.stickers,
    this.description = '',
    this.icon = '',
    this.isUnlocked = true,
  });

  final String id;
  final String name;
  final List<StickerType> stickers;
  final String description;
  final String icon;
  final bool isUnlocked;

  @override
  List<Object?> get props => [id, name, stickers, description, icon, isUnlocked];
}

/// Central registry for all available stickers in Kids Artist Studio.
abstract final class StickerLibrary {
  static const String starterPackId = 'starter';
  static const String spacePackId = 'space';
  static const String dinosaurPackId = 'dinosaur';
  static const String fantasyPackId = 'fantasy';
  static const String oceanPackId = 'ocean';
  static const String holidayPackId = 'holiday';

  static const List<StickerDefinition> _catalog = [
    // --- STARTER PACK (40 stickers) ---
    StickerDefinition(id: 'stk_puppy', type: StickerType.puppy, name: 'Puppy', assetPath: '🐶', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_kitten', type: StickerType.kitten, name: 'Kitten', assetPath: '🐱', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_bunny', type: StickerType.bunny, name: 'Bunny', assetPath: '🐰', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_panda', type: StickerType.panda, name: 'Panda', assetPath: '🐼', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_bear', type: StickerType.bear, name: 'Bear', assetPath: '🐻', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_lion', type: StickerType.lion, name: 'Lion', assetPath: '🦁', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_monkey', type: StickerType.monkey, name: 'Monkey', assetPath: '🐵', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_butterfly', type: StickerType.butterfly, name: 'Butterfly', assetPath: '🦋', category: StickerCategory.animals),
    StickerDefinition(id: 'stk_rainbow', type: StickerType.rainbow, name: 'Rainbow', assetPath: '🌈', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_sun', type: StickerType.sun, name: 'Sun', assetPath: '☀️', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_cloud', type: StickerType.cloud, name: 'Cloud', assetPath: '☁️', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_flower', type: StickerType.flower, name: 'Flower', assetPath: '🌸', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_tree', type: StickerType.tree, name: 'Tree', assetPath: '🌳', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_leaf', type: StickerType.leaf, name: 'Leaf', assetPath: '🍃', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_mushroom', type: StickerType.mushroom, name: 'Mushroom', assetPath: '🍄', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_snowflake', type: StickerType.snowflake, name: 'Snowflake', assetPath: '❄️', category: StickerCategory.nature),
    StickerDefinition(id: 'stk_heart', type: StickerType.heart, name: 'Heart', assetPath: '❤️', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_star', type: StickerType.star, name: 'Star', assetPath: '⭐', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_smile', type: StickerType.smile, name: 'Smile', assetPath: '😊', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_balloon', type: StickerType.balloon, name: 'Balloon', assetPath: '🎈', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_gift', type: StickerType.gift, name: 'Gift', assetPath: '🎁', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_crown', type: StickerType.crown, name: 'Crown', assetPath: '👑', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_sparkle', type: StickerType.sparkle, name: 'Sparkle', assetPath: '✨', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_music', type: StickerType.musicNote, name: 'Music', assetPath: '🎵', category: StickerCategory.fun),
    StickerDefinition(id: 'stk_apple', type: StickerType.apple, name: 'Apple', assetPath: '🍎', category: StickerCategory.food),
    StickerDefinition(id: 'stk_ice_cream', type: StickerType.iceCream, name: 'Ice Cream', assetPath: '🍦', category: StickerCategory.food),
    StickerDefinition(id: 'stk_cupcake', type: StickerType.cupcake, name: 'Cupcake', assetPath: '🧁', category: StickerCategory.food),
    StickerDefinition(id: 'stk_donut', type: StickerType.donut, name: 'Donut', assetPath: '🍩', category: StickerCategory.food),
    StickerDefinition(id: 'stk_pizza', type: StickerType.pizza, name: 'Pizza', assetPath: '🍕', category: StickerCategory.food),
    StickerDefinition(id: 'stk_watermelon', type: StickerType.watermelon, name: 'Watermelon', assetPath: '🍉', category: StickerCategory.food),
    StickerDefinition(id: 'stk_unicorn', type: StickerType.unicorn, name: 'Unicorn', assetPath: '🦄', category: StickerCategory.fantasy),
    StickerDefinition(id: 'stk_magic_wand', type: StickerType.magicWand, name: 'Magic Wand', assetPath: '🪄', category: StickerCategory.fantasy),
    StickerDefinition(id: 'stk_fairy', type: StickerType.fairy, name: 'Fairy', assetPath: '🧚', category: StickerCategory.fantasy),
    StickerDefinition(id: 'stk_castle', type: StickerType.castle, name: 'Castle', assetPath: '🏰', category: StickerCategory.fantasy),
    StickerDefinition(id: 'stk_treasure', type: StickerType.treasureChest, name: 'Treasure', assetPath: '💰', category: StickerCategory.fantasy),
    StickerDefinition(id: 'stk_planet', type: StickerType.planet, name: 'Planet', assetPath: '🪐', category: StickerCategory.space),
    StickerDefinition(id: 'stk_moon', type: StickerType.moon, name: 'Moon', assetPath: '🌙', category: StickerCategory.space),
    StickerDefinition(id: 'stk_astronaut', type: StickerType.astronaut, name: 'Astronaut', assetPath: '🧑‍🚀', category: StickerCategory.space),
    StickerDefinition(id: 'stk_ufo', type: StickerType.ufo, name: 'UFO', assetPath: '🛸', category: StickerCategory.space),
    StickerDefinition(id: 'stk_comet', type: StickerType.comet, name: 'Comet', assetPath: '☄️', category: StickerCategory.space),

    // --- SPACE PACK (20 stickers) ---
    StickerDefinition(id: 'stk_spc_alien', type: StickerType.spaceAlien, name: 'Alien', assetPath: '👽', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_saturn', type: StickerType.spaceSaturn, name: 'Saturn', assetPath: '🪐', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_earth', type: StickerType.spaceEarth, name: 'Earth', assetPath: '🌍', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_mars', type: StickerType.spaceMars, name: 'Mars', assetPath: '🔴', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_galaxy', type: StickerType.spaceGalaxy, name: 'Galaxy', assetPath: '🌌', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_ship', type: StickerType.spaceSpaceship, name: 'Spaceship', assetPath: '🛸', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_helmet', type: StickerType.spaceHelmet, name: 'Helmet', assetPath: '👨‍🚀', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_sat', type: StickerType.spaceSatellite, name: 'Satellite', assetPath: '🛰️', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_ast', type: StickerType.spaceAsteroid, name: 'Asteroid', assetPath: '🪨', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_tel', type: StickerType.spaceTelescope, name: 'Telescope', assetPath: '🔭', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_shot', type: StickerType.spaceShootingStar, name: 'Shooting Star', assetPath: '🌠', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_rover', type: StickerType.spaceRover, name: 'Rover', assetPath: '🏎️', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_rock', type: StickerType.spaceRocket, name: 'Rocket', assetPath: '🚀', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_sun', type: StickerType.spaceSun, name: 'Sun', assetPath: '☀️', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_moon', type: StickerType.spaceMoonFull, name: 'Full Moon', assetPath: '🌕', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_star', type: StickerType.spaceStarGold, name: 'Gold Star', assetPath: '🌟', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_neb', type: StickerType.spaceNebula, name: 'Nebula', assetPath: '☁️', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_hole', type: StickerType.spaceBlackHole, name: 'Black Hole', assetPath: '🕳️', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_const', type: StickerType.spaceConstellation, name: 'Constellation', assetPath: '🌌', category: StickerCategory.space, packId: spacePackId),
    StickerDefinition(id: 'stk_spc_ufo', type: StickerType.spaceUfoGreen, name: 'Green UFO', assetPath: '🛸', category: StickerCategory.space, packId: spacePackId),

    // --- DINOSAUR PACK (20 stickers) ---
    StickerDefinition(id: 'stk_dino_trex', type: StickerType.dinoTRex, name: 'T-Rex', assetPath: '🦖', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_tri', type: StickerType.dinoTriceratops, name: 'Triceratops', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_steg', type: StickerType.dinoStegosaurus, name: 'Stegosaurus', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_bront', type: StickerType.dinoBrontosaurus, name: 'Brontosaurus', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_vel', type: StickerType.dinoVelociraptor, name: 'Velociraptor', assetPath: '🦖', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_pter', type: StickerType.dinoPterodactyl, name: 'Pterodactyl', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_brach', type: StickerType.dinoBrachiosaurus, name: 'Brachiosaurus', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_ankyl', type: StickerType.dinoAnkylosaurus, name: 'Ankylosaurus', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_spin', type: StickerType.dinoSpinosaurus, name: 'Spinosaurus', assetPath: '🦖', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_egg', type: StickerType.dinoEgg, name: 'Dino Egg', assetPath: '🥚', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_baby', type: StickerType.dinoBaby, name: 'Baby Dino', assetPath: '🐣', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_foot', type: StickerType.dinoFootprint, name: 'Footprint', assetPath: '🐾', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_fossil', type: StickerType.dinoFossil, name: 'Fossil', assetPath: '🦴', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_volc', type: StickerType.dinoVolcano, name: 'Volcano', assetPath: '🌋', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_bone', type: StickerType.dinoBone, name: 'Bone', assetPath: '🦴', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_hat', type: StickerType.dinoHat, name: 'Dino Hat', assetPath: '🎩', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_nest', type: StickerType.dinoEggNest, name: 'Egg Nest', assetPath: '🪺', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_fly', type: StickerType.dinoFlying, name: 'Flying Dino', assetPath: '🦕', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_land', type: StickerType.dinoLandscape, name: 'Dino Land', assetPath: '🏞️', category: StickerCategory.dinosaurs, packId: dinosaurPackId),
    StickerDefinition(id: 'stk_dino_friend', type: StickerType.dinoFriendly, name: 'Friendly Dino', assetPath: '🦖', category: StickerCategory.dinosaurs, packId: dinosaurPackId),

    // --- FANTASY PACK (20 stickers) ---
    StickerDefinition(id: 'stk_fant_drag', type: StickerType.fantDragon, name: 'Dragon', assetPath: '🐉', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_wiz', type: StickerType.fantWizard, name: 'Wizard', assetPath: '🧙', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_pot', type: StickerType.fantPotion, name: 'Potion', assetPath: '🧪', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_knight', type: StickerType.fantKnight, name: 'Knight', assetPath: '🛡️', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_prin', type: StickerType.fantPrincess, name: 'Princess', assetPath: '👸', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_wings', type: StickerType.fantFairyWings, name: 'Wings', assetPath: '🦋', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_hat', type: StickerType.fantWizardHat, name: 'Wizard Hat', assetPath: '🧙', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_cryst', type: StickerType.fantCrystal, name: 'Crystal', assetPath: '💎', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_peg', type: StickerType.fantPegasus, name: 'Pegasus', assetPath: '🦄', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_tree', type: StickerType.fantEnchantedTree, name: 'Enchanted Tree', assetPath: '🌳', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_uni', type: StickerType.fantUnicornPink, name: 'Pink Unicorn', assetPath: '🦄', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_wand', type: StickerType.fantMagicWandGlow, name: 'Glow Wand', assetPath: '🪄', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_dust', type: StickerType.fantFairyDust, name: 'Fairy Dust', assetPath: '✨', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_cast', type: StickerType.fantCastleCloud, name: 'Cloud Castle', assetPath: '🏰', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_gold', type: StickerType.fantTreasureGold, name: 'Gold Treasure', assetPath: '💰', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_rbow', type: StickerType.fantRainbowGold, name: 'Gold Rainbow', assetPath: '🌈', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_star', type: StickerType.fantMagicStar, name: 'Magic Star', assetPath: '🌟', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_mer', type: StickerType.fantMermaid, name: 'Mermaid', assetPath: '🧜', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_phx', type: StickerType.fantPhoenix, name: 'Phoenix', assetPath: '🐦', category: StickerCategory.fantasy, packId: fantasyPackId),
    StickerDefinition(id: 'stk_fant_lamp', type: StickerType.fantGenieLamp, name: 'Genie Lamp', assetPath: '🪔', category: StickerCategory.fantasy, packId: fantasyPackId),

    // --- OCEAN PACK (20 stickers) ---
    StickerDefinition(id: 'stk_ocn_dol', type: StickerType.oceanDolphin, name: 'Dolphin', assetPath: '🐬', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_whale', type: StickerType.oceanWhale, name: 'Whale', assetPath: '🐋', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_shark', type: StickerType.oceanShark, name: 'Shark', assetPath: '🦈', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_octo', type: StickerType.oceanOctopus, name: 'Octopus', assetPath: '🐙', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_turt', type: StickerType.oceanTurtle, name: 'Turtle', assetPath: '🐢', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_horse', type: StickerType.oceanSeahorse, name: 'Seahorse', assetPath: '🦐', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_jelly', type: StickerType.oceanJellyfish, name: 'Jellyfish', assetPath: '🪼', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_crab', type: StickerType.oceanCrab, name: 'Crab', assetPath: '🦀', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_star', type: StickerType.oceanStarfish, name: 'Starfish', assetPath: '🌟', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_fish', type: StickerType.oceanFish, name: 'Fish', assetPath: '🐠', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_coral', type: StickerType.oceanCoral, name: 'Coral', assetPath: '🪸', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_shell', type: StickerType.oceanSeashell, name: 'Seashell', assetPath: '🐚', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_sub', type: StickerType.oceanSubmarine, name: 'Submarine', assetPath: '🚢', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_light', type: StickerType.oceanLighthouse, name: 'Lighthouse', assetPath: '🚨', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_sail', type: StickerType.oceanSailboat, name: 'Sailboat', assetPath: '⛵', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_isl', type: StickerType.oceanIsland, name: 'Island', assetPath: '🏝️', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_bub', type: StickerType.oceanBubble, name: 'Bubble', assetPath: '🫧', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_wave', type: StickerType.oceanWave, name: 'Wave', assetPath: '🌊', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_anch', type: StickerType.oceanAnchor, name: 'Anchor', assetPath: '⚓', category: StickerCategory.ocean, packId: oceanPackId),
    StickerDefinition(id: 'stk_ocn_peng', type: StickerType.oceanPenguin, name: 'Penguin', assetPath: '🐧', category: StickerCategory.ocean, packId: oceanPackId),

    // --- HOLIDAY PACK (20 stickers) ---
    StickerDefinition(id: 'stk_holl_tree', type: StickerType.hollChristmasTree, name: 'Xmas Tree', assetPath: '🎄', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_santa', type: StickerType.hollSanta, name: 'Santa', assetPath: '🎅', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_snow', type: StickerType.hollSnowman, name: 'Snowman', assetPath: '☃️', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_candy', type: StickerType.hollCandyCane, name: 'Candy Cane', assetPath: '🍭', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_rein', type: StickerType.hollReindeer, name: 'Reindeer', assetPath: '🦌', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_bell', type: StickerType.hollChristmasBell, name: 'Xmas Bell', assetPath: '🔔', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_star', type: StickerType.hollHolidayStar, name: 'Holiday Star', assetPath: '🌟', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_pump', type: StickerType.hollPumpkin, name: 'Pumpkin', assetPath: '🎃', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_hat', type: StickerType.hollPartyHat, name: 'Party Hat', assetPath: '🥳', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_cake', type: StickerType.hollBirthdayCake, name: 'Bday Cake', assetPath: '🎂', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_conf', type: StickerType.hollConfetti, name: 'Confetti', assetPath: '🎊', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_fire', type: StickerType.hollFirework, name: 'Firework', assetPath: '🎆', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_celeb', type: StickerType.hollCelebrationStar, name: 'Celeb Star', assetPath: '🌟', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_bow', type: StickerType.hollPresentBow, name: 'Present Bow', assetPath: '🎀', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_light', type: StickerType.hollHolidayLights, name: 'Holiday Lights', assetPath: '🏮', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_orn', type: StickerType.hollFestiveOrnament, name: 'Ornament', assetPath: '🎄', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_heart', type: StickerType.hollHeartRed, name: 'Red Heart', assetPath: '❤️', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_ball', type: StickerType.hollBalloonBlue, name: 'Blue Balloon', assetPath: '🎈', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_gift', type: StickerType.hollGiftBox, name: 'Gift Box', assetPath: '🎁', category: StickerCategory.holiday, packId: holidayPackId),
    StickerDefinition(id: 'stk_holl_spk', type: StickerType.hollSparkler, name: 'Sparkler', assetPath: '🎇', category: StickerCategory.holiday, packId: holidayPackId),
  ];

  static List<StickerDefinition> get all => _catalog;

  static List<StickerPack> get packs => [
    StickerPack(
      id: starterPackId,
      name: 'Starter',
      description: 'Your favorite first stickers',
      icon: '🐶',
      stickers: _catalog.where((s) => s.packId == starterPackId).map((s) => s.type).toList(),
    ),
    StickerPack(
      id: spacePackId,
      name: 'Space',
      description: 'Explore the stars and planets',
      icon: '🚀',
      stickers: _catalog.where((s) => s.packId == spacePackId).map((s) => s.type).toList(),
    ),
    StickerPack(
      id: dinosaurPackId,
      name: 'Dinosaur',
      description: 'Meet friendly prehistoric friends',
      icon: '🦖',
      stickers: _catalog.where((s) => s.packId == dinosaurPackId).map((s) => s.type).toList(),
    ),
    StickerPack(
      id: fantasyPackId,
      name: 'Fantasy',
      description: 'Magic dragons and fairy tales',
      icon: '🦄',
      stickers: _catalog.where((s) => s.packId == fantasyPackId).map((s) => s.type).toList(),
    ),
    StickerPack(
      id: oceanPackId,
      name: 'Ocean',
      description: 'Deep sea animals and treasures',
      icon: '🐬',
      stickers: _catalog.where((s) => s.packId == oceanPackId).map((s) => s.type).toList(),
    ),
    StickerPack(
      id: holidayPackId,
      name: 'Holiday',
      description: 'Celebrate special days and seasons',
      icon: '🎄',
      isUnlocked: true,
      stickers: _catalog.where((s) => s.packId == holidayPackId).map((s) => s.type).toList(),
    ),
  ];

  static StickerPack get starterPack => packs.first;

  static StickerDefinition? findById(String id) {
    try {
      return _catalog.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  static StickerDefinition getByType(StickerType type) {
    return _catalog.firstWhere((s) => s.type == type);
  }

  static List<StickerDefinition> byCategory(StickerCategory category) {
    return _catalog.where((s) => s.category == category).toList();
  }

  static List<StickerDefinition> byPack(String packId) {
    return _catalog.where((s) => s.packId == packId).toList();
  }
}
