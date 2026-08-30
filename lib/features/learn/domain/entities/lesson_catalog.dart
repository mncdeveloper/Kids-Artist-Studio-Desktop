import 'lesson.dart';

/// Central data source for all drawing lessons (Feature-08A).
///
/// Phase 8B-4/5: All 10 lessons populated with animated stroke data and artwork.
/// Uses normalized (1000x1000) coordinates for device-independent animations.
abstract final class LessonCatalog {
  static const List<LessonCategory> _categories = [
    LessonCategory(
      id: 'animals',
      title: 'Animals',
      description: 'Learn to draw your favorite animals using simple shapes!',
      sortOrder: 1,
    ),
    LessonCategory(
      id: 'nature',
      title: 'Nature',
      description: 'Draw the beautiful world around you.',
      sortOrder: 2,
    ),
    LessonCategory(
      id: 'vehicles',
      title: 'Vehicles',
      description: 'Learn to draw things that go zoom, splash, and blast off!',
      sortOrder: 3,
    ),
  ];

  // --- STROKE DATA CONSTANTS ---
  static const _catHead = [500.0, 250.0, 600.0, 280.0, 650.0, 400.0, 600.0, 520.0, 500.0, 550.0, 400.0, 520.0, 350.0, 400.0, 400.0, 280.0, 500.0, 250.0];
  static const _catEarL = [400.0, 280.0, 350.0, 180.0, 480.0, 260.0];
  static const _catEarR = [600.0, 280.0, 650.0, 180.0, 520.0, 260.0];
  static const _catEyeL = [430.0, 380.0, 440.0, 370.0, 450.0, 380.0, 440.0, 390.0, 430.0, 380.0];
  static const _catEyeR = [550.0, 380.0, 560.0, 370.0, 570.0, 380.0, 560.0, 390.0, 550.0, 380.0];
  static const _catNose = [480.0, 440.0, 520.0, 440.0, 500.0, 470.0, 480.0, 440.0];
  static const _catMouthL = [500.0, 470.0, 500.0, 510.0, 460.0, 530.0];
  static const _catMouthR = [500.0, 510.0, 540.0, 530.0];
  static const _catBody = [500.0, 550.0, 650.0, 600.0, 700.0, 750.0, 650.0, 900.0, 500.0, 950.0, 350.0, 900.0, 300.0, 750.0, 350.0, 600.0, 500.0, 550.0];
  static const _catLeg1 = [380.0, 900.0, 380.0, 960.0, 420.0, 960.0, 420.0, 900.0];
  static const _catLeg2 = [460.0, 930.0, 460.0, 980.0, 500.0, 980.0, 500.0, 930.0];
  static const _catLeg3 = [540.0, 930.0, 540.0, 980.0, 580.0, 980.0, 580.0, 930.0];
  static const _catLeg4 = [620.0, 900.0, 620.0, 960.0, 660.0, 960.0, 660.0, 900.0];
  static const _catTail = [680.0, 800.0, 850.0, 750.0, 900.0, 850.0, 850.0, 950.0];
  static const _catW1 = [380.0, 450.0, 280.0, 430.0];
  static const _catW2 = [380.0, 470.0, 280.0, 470.0];
  static const _catW3 = [380.0, 490.0, 280.0, 510.0];
  static const _catW4 = [620.0, 450.0, 720.0, 430.0];
  static const _catW5 = [620.0, 470.0, 720.0, 470.0];
  static const _catW6 = [620.0, 490.0, 720.0, 510.0];

  static const _dogHead = [500.0, 300.0, 600.0, 330.0, 650.0, 450.0, 600.0, 570.0, 500.0, 600.0, 400.0, 570.0, 350.0, 450.0, 400.0, 330.0, 500.0, 300.0];
  static const _dogEarL = [400.0, 330.0, 320.0, 350.0, 330.0, 500.0, 420.0, 450.0];
  static const _dogEarR = [600.0, 330.0, 680.0, 350.0, 670.0, 500.0, 580.0, 450.0];
  static const _dogEyeL = [440.0, 430.0, 460.0, 430.0, 450.0, 450.0, 440.0, 430.0];
  static const _dogEyeR = [540.0, 430.0, 560.0, 430.0, 550.0, 450.0, 540.0, 430.0];
  static const _dogNose = [480.0, 500.0, 520.0, 500.0, 500.0, 530.0, 480.0, 500.0];
  static const _dogBody = [500.0, 600.0, 700.0, 650.0, 750.0, 800.0, 700.0, 950.0, 500.0, 980.0, 300.0, 950.0, 250.0, 800.0, 300.0, 650.0, 500.0, 600.0];
  static const _dogLeg1 = [350.0, 950.0, 350.0, 990.0, 400.0, 990.0];
  static const _dogLeg2 = [450.0, 980.0, 450.0, 995.0, 500.0, 995.0];
  static const _dogLeg3 = [550.0, 980.0, 550.0, 995.0, 600.0, 995.0];
  static const _dogLeg4 = [650.0, 950.0, 650.0, 990.0, 700.0, 990.0];
  static const _dogTail = [750.0, 800.0, 850.0, 700.0, 800.0, 650.0];

  static const _lionFace = [500.0, 350.0, 580.0, 380.0, 620.0, 480.0, 580.0, 580.0, 500.0, 610.0, 420.0, 580.0, 380.0, 480.0, 420.0, 380.0, 500.0, 350.0];
  static const _lionMane = [500.0, 250.0, 650.0, 280.0, 750.0, 400.0, 720.0, 600.0, 500.0, 700.0, 280.0, 600.0, 250.0, 400.0, 350.0, 280.0, 500.0, 250.0];
  static const _lionNose = [470.0, 500.0, 530.0, 500.0, 500.0, 540.0, 470.0, 500.0];
  static const _lionBody = [500.0, 700.0, 800.0, 700.0, 850.0, 850.0, 800.0, 950.0, 200.0, 950.0, 150.0, 850.0, 200.0, 700.0, 500.0, 700.0];
  static const _lionTail = [850.0, 850.0, 950.0, 750.0, 920.0, 700.0];

  static const _eleHead = [500.0, 300.0, 600.0, 350.0, 600.0, 500.0, 500.0, 550.0, 400.0, 500.0, 400.0, 350.0, 500.0, 300.0];
  static const _eleEarL = [400.0, 350.0, 250.0, 300.0, 200.0, 450.0, 300.0, 550.0, 400.0, 500.0];
  static const _eleEarR = [600.0, 350.0, 750.0, 300.0, 800.0, 450.0, 700.0, 550.0, 600.0, 500.0];
  static const _eleTrunk = [500.0, 550.0, 480.0, 650.0, 520.0, 750.0, 450.0, 800.0];
  static const _eleBody = [500.0, 400.0, 800.0, 450.0, 850.0, 750.0, 750.0, 950.0, 250.0, 950.0, 150.0, 750.0, 200.0, 450.0, 500.0, 400.0];

  static const _treeTrunk = [450.0, 950.0, 480.0, 500.0, 520.0, 500.0, 550.0, 950.0];
  static const _treeBranch1 = [480.0, 650.0, 350.0, 550.0];
  static const _treeBranch2 = [520.0, 600.0, 650.0, 500.0];
  static const _treeCrown = [500.0, 150.0, 700.0, 250.0, 800.0, 450.0, 700.0, 650.0, 500.0, 700.0, 300.0, 650.0, 200.0, 450.0, 300.0, 250.0, 500.0, 150.0];

  static const _flowerCenter = [500.0, 400.0, 550.0, 420.0, 550.0, 480.0, 500.0, 500.0, 450.0, 480.0, 450.0, 420.0, 500.0, 400.0];
  static const _flowerPetal1 = [500.0, 400.0, 500.0, 300.0, 550.0, 300.0, 550.0, 400.0];
  static const _flowerPetal2 = [550.0, 420.0, 650.0, 420.0, 650.0, 480.0, 550.0, 480.0];
  static const _flowerPetal3 = [500.0, 500.0, 500.0, 600.0, 450.0, 600.0, 450.0, 500.0];
  static const _flowerPetal4 = [450.0, 480.0, 350.0, 480.0, 350.0, 420.0, 450.0, 420.0];
  static const _flowerStem = [500.0, 600.0, 500.0, 950.0];
  static const _flowerLeaf = [500.0, 750.0, 600.0, 700.0, 500.0, 800.0];

  static const _sunCircle = [500.0, 300.0, 650.0, 350.0, 700.0, 500.0, 650.0, 650.0, 500.0, 700.0, 350.0, 650.0, 300.0, 500.0, 350.0, 350.0, 500.0, 300.0];
  static const _sunRay1 = [500.0, 250.0, 500.0, 150.0];
  static const _sunRay2 = [700.0, 350.0, 800.0, 250.0];
  static const _sunRay3 = [750.0, 500.0, 850.0, 500.0];
  static const _sunRay4 = [700.0, 650.0, 800.0, 750.0];
  static const _sunRay5 = [500.0, 750.0, 500.0, 850.0];
  static const _sunRay6 = [300.0, 650.0, 200.0, 750.0];
  static const _sunRay7 = [250.0, 500.0, 150.0, 500.0];
  static const _sunRay8 = [300.0, 350.0, 200.0, 250.0];

  static const _carBottom = [200.0, 700.0, 800.0, 700.0, 800.0, 850.0, 200.0, 850.0, 200.0, 700.0];
  static const _carTop = [300.0, 700.0, 400.0, 550.0, 600.0, 550.0, 700.0, 700.0];
  static const _carWheel1 = [300.0, 850.0, 350.0, 850.0, 350.0, 920.0, 300.0, 920.0, 300.0, 850.0];
  static const _carWheel2 = [650.0, 850.0, 700.0, 850.0, 700.0, 920.0, 650.0, 920.0, 650.0, 850.0];

  static const _rocketBody = [400.0, 800.0, 600.0, 800.0, 600.0, 300.0, 400.0, 300.0, 400.0, 800.0];
  static const _rocketNose = [400.0, 300.0, 500.0, 150.0, 600.0, 300.0];
  static const _rocketFinL = [400.0, 800.0, 300.0, 900.0, 400.0, 700.0];
  static const _rocketFinR = [600.0, 800.0, 700.0, 900.0, 600.0, 700.0];
  static const _rocketWindow = [500.0, 400.0, 530.0, 430.0, 500.0, 460.0, 470.0, 430.0, 500.0, 400.0];
  static const _rocketFlame = [450.0, 800.0, 500.0, 950.0, 550.0, 800.0];

  static const _boatHull = [200.0, 700.0, 800.0, 700.0, 700.0, 850.0, 300.0, 850.0, 200.0, 700.0];
  static const _boatMast = [500.0, 700.0, 500.0, 250.0];
  static const _boatSail = [500.0, 300.0, 750.0, 500.0, 500.0, 650.0];
  static const _boatDeck = [300.0, 700.0, 700.0, 700.0];
  static const _boatWindow = [350.0, 750.0, 380.0, 750.0, 380.0, 780.0, 350.0, 780.0, 350.0, 750.0];
  static const _waterWaves = [100.0, 900.0, 200.0, 850.0, 300.0, 900.0, 400.0, 850.0, 500.0, 900.0, 600.0, 850.0, 700.0, 900.0, 800.0, 850.0, 900.0, 900.0];

  static const _eleLegs = [300.0, 950.0, 300.0, 990.0, 350.0, 990.0, 350.0, 950.0, 450.0, 950.0, 450.0, 990.0, 450.0, 990.0, 450.0, 950.0, 550.0, 950.0, 550.0, 990.0, 600.0, 990.0, 600.0, 950.0, 650.0, 950.0, 650.0, 990.0, 700.0, 990.0, 700.0, 950.0];
  static const _eleTail = [800.0, 750.0, 900.0, 800.0, 880.0, 850.0];
  static const _eleEye = [450.0, 400.0, 460.0, 400.0, 455.0, 410.0, 450.0, 400.0];

  static const _sunEyes = [430.0, 450.0, 440.0, 450.0, 435.0, 460.0, 430.0, 450.0, 560.0, 450.0, 570.0, 450.0, 565.0, 460.0, 560.0, 450.0];
  static const _sunSmile = [450.0, 550.0, 500.0, 600.0, 550.0, 550.0];
  static const _cloudBody = [100.0, 200.0, 150.0, 150.0, 250.0, 150.0, 300.0, 200.0, 250.0, 250.0, 150.0, 250.0, 100.0, 200.0];

  static const _dogSpots = [400.0, 750.0, 420.0, 750.0, 410.0, 770.0, 400.0, 750.0, 600.0, 850.0, 630.0, 850.0, 615.0, 880.0, 600.0, 850.0];
  static const _dogCollar = [400.0, 600.0, 600.0, 600.0];

  static const _treeApples = [400.0, 300.0, 420.0, 300.0, 410.0, 320.0, 400.0, 300.0, 600.0, 450.0, 620.0, 450.0, 610.0, 470.0, 600.0, 450.0, 300.0, 500.0, 320.0, 500.0, 310.0, 520.0, 300.0, 500.0];

  static const _flowerGround = [200.0, 950.0, 800.0, 950.0];

  static const _carWindow = [400.0, 570.0, 550.0, 570.0, 550.0, 680.0, 400.0, 680.0, 400.0, 570.0];
  static const _carLight = [200.0, 750.0, 220.0, 750.0, 210.0, 780.0, 200.0, 750.0];

  static const _rocketStars = [100.0, 100.0, 120.0, 120.0, 150.0, 300.0, 170.0, 320.0, 800.0, 100.0, 820.0, 120.0];

  static const _monkeyHead = [500.0, 300.0, 600.0, 330.0, 650.0, 450.0, 600.0, 570.0, 500.0, 600.0, 400.0, 570.0, 350.0, 450.0, 400.0, 330.0, 500.0, 300.0];
  static const _monkeyEarL = [400.0, 350.0, 350.0, 320.0, 320.0, 420.0, 400.0, 450.0];
  static const _monkeyEarR = [600.0, 350.0, 650.0, 320.0, 680.0, 420.0, 600.0, 450.0];
  static const _monkeyFace = [500.0, 380.0, 580.0, 420.0, 580.0, 520.0, 500.0, 550.0, 420.0, 520.0, 420.0, 420.0, 500.0, 380.0];
  static const _monkeyFeatures = [460.0, 450.0, 470.0, 450.0, 530.0, 450.0, 540.0, 450.0, 500.0, 500.0, 480.0, 530.0, 520.0, 530.0];
  static const _monkeyBody = [500.0, 600.0, 650.0, 650.0, 680.0, 800.0, 650.0, 950.0, 500.0, 980.0, 350.0, 950.0, 320.0, 800.0, 350.0, 650.0, 500.0, 600.0];
  static const _monkeyTail = [680.0, 750.0, 850.0, 700.0, 900.0, 800.0, 850.0, 900.0, 750.0, 850.0];

  static const _fishBody = [200.0, 500.0, 400.0, 350.0, 700.0, 350.0, 850.0, 500.0, 700.0, 650.0, 400.0, 650.0, 200.0, 500.0];
  static const _fishTail = [850.0, 500.0, 950.0, 350.0, 950.0, 650.0, 850.0, 500.0];
  static const _fishFins = [500.0, 350.0, 600.0, 250.0, 700.0, 350.0, 500.0, 650.0, 600.0, 750.0, 700.0, 650.0];
  static const _fishEye = [350.0, 450.0, 370.0, 450.0, 360.0, 470.0, 350.0, 450.0];
  static const _fishBubbles = [150.0, 400.0, 160.0, 400.0, 100.0, 300.0, 110.0, 300.0, 180.0, 200.0, 190.0, 200.0];

  static const _birdBody = [400.0, 400.0, 600.0, 400.0, 700.0, 600.0, 600.0, 800.0, 400.0, 800.0, 300.0, 600.0, 400.0, 400.0];
  static const _birdBeak = [300.0, 550.0, 200.0, 600.0, 300.0, 650.0];
  static const _birdWing = [450.0, 500.0, 650.0, 500.0, 600.0, 700.0, 450.0, 700.0, 450.0, 500.0];
  static const _birdTail = [700.0, 600.0, 850.0, 550.0, 850.0, 650.0, 700.0, 600.0];
  static const _birdLegs = [450.0, 800.0, 450.0, 900.0, 550.0, 800.0, 550.0, 900.0];

  static const _bunnyHead = [500.0, 350.0, 600.0, 380.0, 630.0, 480.0, 600.0, 580.0, 500.0, 610.0, 400.0, 580.0, 370.0, 480.0, 400.0, 380.0, 500.0, 350.0];
  static const _bunnyEarL = [420.0, 380.0, 380.0, 150.0, 460.0, 360.0];
  static const _bunnyEarR = [580.0, 380.0, 620.0, 150.0, 540.0, 360.0];
  static const _bunnyFace = [450.0, 480.0, 460.0, 480.0, 540.0, 480.0, 550.0, 480.0, 500.0, 530.0, 480.0, 560.0, 520.0, 560.0];
  static const _bunnyBody = [500.0, 610.0, 700.0, 650.0, 750.0, 800.0, 700.0, 950.0, 500.0, 980.0, 300.0, 950.0, 250.0, 800.0, 300.0, 650.0, 500.0, 610.0];
  static const _bunnyTail = [250.0, 850.0, 220.0, 820.0, 200.0, 850.0, 220.0, 880.0, 250.0, 850.0];

  static const _frogHead = [500.0, 400.0, 700.0, 450.0, 750.0, 600.0, 700.0, 750.0, 500.0, 800.0, 300.0, 750.0, 250.0, 600.0, 300.0, 450.0, 500.0, 400.0];
  static const _frogEyes = [350.0, 450.0, 400.0, 400.0, 450.0, 450.0, 550.0, 450.0, 600.0, 400.0, 650.0, 450.0];
  static const _frogMouth = [350.0, 650.0, 500.0, 720.0, 650.0, 650.0];
  static const _frogLegsFront = [350.0, 750.0, 320.0, 850.0, 350.0, 850.0, 650.0, 750.0, 680.0, 850.0, 650.0, 850.0];
  static const _frogLegsBack = [300.0, 700.0, 200.0, 800.0, 250.0, 850.0, 700.0, 700.0, 800.0, 800.0, 750.0, 850.0];

  static const _ladybugBody = [500.0, 200.0, 800.0, 350.0, 850.0, 650.0, 500.0, 900.0, 150.0, 650.0, 200.0, 350.0, 500.0, 200.0];
  static const _ladybugHead = [500.0, 200.0, 400.0, 150.0, 600.0, 150.0, 500.0, 200.0];
  static const _ladybugSplit = [500.0, 200.0, 500.0, 900.0];
  static const _ladybugSpots = [350.0, 400.0, 370.0, 400.0, 650.0, 450.0, 670.0, 450.0, 300.0, 650.0, 320.0, 650.0, 700.0, 700.0, 720.0, 700.0];
  static const _ladybugLegs = [180.0, 450.0, 100.0, 400.0, 180.0, 600.0, 100.0, 650.0, 820.0, 450.0, 900.0, 400.0, 820.0, 600.0, 900.0, 650.0];

  static const _cherriesBody = [350.0, 750.0, 450.0, 780.0, 450.0, 880.0, 350.0, 920.0, 250.0, 880.0, 250.0, 780.0, 350.0, 750.0, 650.0, 650.0, 750.0, 680.0, 750.0, 780.0, 650.0, 820.0, 550.0, 780.0, 550.0, 680.0, 650.0, 650.0];
  static const _cherriesStems = [350.0, 750.0, 500.0, 400.0, 650.0, 650.0, 500.0, 400.0];
  static const _cherriesLeaf = [500.0, 400.0, 650.0, 300.0, 750.0, 350.0, 500.0, 400.0];

  static const _moonBody = [500.0, 200.0, 700.0, 300.0, 800.0, 500.0, 700.0, 700.0, 500.0, 800.0, 600.0, 700.0, 650.0, 500.0, 600.0, 300.0, 500.0, 200.0];
  static const _moonFace = [650.0, 400.0, 670.0, 400.0, 660.0, 410.0, 650.0, 400.0, 680.0, 550.0, 720.0, 580.0, 680.0, 610.0];
  static const _moonStars = [200.0, 200.0, 210.0, 200.0, 300.0, 100.0, 310.0, 100.0, 100.0, 500.0, 110.0, 500.0, 250.0, 850.0, 260.0, 850.0];

  static const _balloonBody = [500.0, 100.0, 750.0, 200.0, 800.0, 450.0, 500.0, 700.0, 200.0, 450.0, 250.0, 200.0, 500.0, 100.0];
  static const _balloonLines = [300.0, 600.0, 400.0, 800.0, 700.0, 600.0, 600.0, 800.0];
  static const _balloonBasket = [400.0, 800.0, 600.0, 800.0, 600.0, 950.0, 400.0, 950.0, 400.0, 800.0];
  static const _balloonPattern = [250.0, 300.0, 750.0, 300.0, 220.0, 450.0, 780.0, 450.0];

  static const _bikeWheels = [300.0, 800.0, 400.0, 800.0, 400.0, 950.0, 300.0, 950.0, 300.0, 800.0, 700.0, 800.0, 800.0, 800.0, 800.0, 950.0, 700.0, 950.0, 700.0, 800.0];
  static const _bikeFrame = [350.0, 875.0, 550.0, 875.0, 550.0, 500.0, 350.0, 875.0, 750.0, 875.0, 650.0, 500.0, 550.0, 500.0];
  static const _bikeHandlebars = [650.0, 500.0, 650.0, 400.0, 750.0, 400.0, 600.0, 400.0];
  static const _bikeSeat = [550.0, 500.0, 450.0, 500.0, 500.0, 480.0];

  static const List<Lesson> _lessons = [
    // --- ANIMALS ---
    Lesson(
      id: 'cat',
      title: 'How to Draw a Cat',
      categoryId: 'animals',
      description: 'Learn how simple circles, triangles and lines can become a friendly cat.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 5,
      sortOrder: 1,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_001.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Draw the head', instruction: 'Draw a large circle for the cat\'s head.', tip: 'Try to make it as round as you can!',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _catHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Add the ears', instruction: 'Draw two triangles on top of the head for ears.', tip: 'Make them the same size!',
          practicePrompt: 'Add the ears!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _catHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _catEarL, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _catEarR, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Face details', instruction: 'Add two small circles for eyes, a little triangle for the nose, and a curved line for the mouth.',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _catHead, duration: Duration(milliseconds: 5)), 
            const DemonstrationStroke(points: _catEarL, duration: Duration(milliseconds: 5)), 
            const DemonstrationStroke(points: _catEarR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _catEyeL, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 300)),
            const DemonstrationStroke(points: _catEyeR, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _catNose, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _catMouthL, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _catMouthR, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 50)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Add the body', instruction: 'Draw a large oval under the head for the cat\'s body.',
          practicePrompt: 'Try the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _catHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catEarL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catEarR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catEyeL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catEyeR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catNose, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catMouthL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catMouthR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _catBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Legs and paws', instruction: 'Draw four small ovals at the bottom of the body for the legs.',
          practicePrompt: 'Add the legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _catHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEyeL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEyeR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catMouthL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catMouthR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catLeg1, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _catLeg2, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catLeg3, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catLeg4, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
          ]),
        ),
        LessonStep(
          stepNumber: 6, title: 'Tail and whiskers', instruction: 'Draw a long curved line for the tail and whiskers.',
          practicePrompt: 'Finish with the tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _catHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEyeL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catEyeR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catMouthL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catMouthR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catLeg1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catLeg2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catLeg3, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catLeg4, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _catTail, duration: Duration(seconds: 1), delay: Duration(milliseconds: 300)),
            const DemonstrationStroke(points: _catW1, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catW2, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catW3, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catW4, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catW5, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _catW6, duration: Duration(milliseconds: 200), delay: Duration(milliseconds: 50)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'dog',
      title: 'How to Draw a Dog',
      categoryId: 'animals',
      description: 'Follow these easy steps to draw a happy, floppy-eared puppy.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 6,
      sortOrder: 2,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_073.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Draw the head', instruction: 'Draw a circle for the puppy\'s head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _dogHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Floppy ears', instruction: 'Draw two long, rounded shapes on the sides of the head.',
          practicePrompt: 'Add the ears!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _dogHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _dogEarL, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _dogEarR, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Eyes and nose', instruction: 'Draw two circles for eyes and a bigger oval for the nose.',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _dogHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _dogEarL, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _dogEarR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _dogEyeL, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 300)),
            const DemonstrationStroke(points: _dogEyeR, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _dogNose, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'The body', instruction: 'Draw a larger oval attached to the head for the body.',
          practicePrompt: 'Try the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _dogHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogEarL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogEarR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogEyeL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogEyeR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogNose, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _dogBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Legs and tail', instruction: 'Add four short legs and a happy little tail pointing up.',
          practicePrompt: 'Add the legs and tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _dogHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEyeL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEyeR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogLeg1, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _dogLeg2, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _dogLeg3, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _dogLeg4, duration: Duration(milliseconds: 500), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _dogTail, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 6, title: 'Finishing touches', instruction: 'Add some happy spots and a cute collar!',
          practicePrompt: 'Add the spots and collar!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _dogHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEyeL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogEyeR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogLeg1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogLeg2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogLeg3, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogLeg4, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogTail, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _dogSpots, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _dogCollar, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 100)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'lion',
      title: 'How to Draw a Lion',
      categoryId: 'animals',
      description: 'Discover how to draw the mighty King of the Jungle with a big, brave mane.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 8,
      sortOrder: 3,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_016.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Draw the face', instruction: 'Draw a medium circle for the lion\'s face.',
          practicePrompt: 'Add the face!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _lionFace, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'The big mane', instruction: 'Draw a large, wavy circle all the way around the face.',
          practicePrompt: 'Add the mane!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _lionFace, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _lionMane, duration: Duration(seconds: 2), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Lion features', instruction: 'Add eyes and a wide nose with a smile.',
          practicePrompt: 'Draw the features!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _lionFace, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _lionMane, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _lionNose, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Mighty body', instruction: 'Draw a large rectangle with rounded corners for the lion\'s body.',
          practicePrompt: 'Try the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _lionFace, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _lionMane, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _lionNose, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _lionBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Strong legs and tail', instruction: 'Add four thick legs and a tail.',
          practicePrompt: 'Add the legs and tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _lionFace, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _lionMane, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _lionNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _lionBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _lionTail, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'elephant',
      title: 'How to Draw an Elephant',
      categoryId: 'animals',
      description: 'Learn to draw an elephant with its famous big ears and long, wiggly trunk.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 10,
      sortOrder: 4,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_010.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'The head', instruction: 'Draw a large circle for the head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _eleHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Big ears', instruction: 'Draw two very large half-circles on the sides of the head.',
          practicePrompt: 'Add the ears!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _eleHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _eleEarL, duration: Duration(milliseconds: 1000), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _eleEarR, duration: Duration(milliseconds: 1000), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Long trunk', instruction: 'Draw two long, curved lines coming down from the middle of the face.',
          practicePrompt: 'Draw the trunk!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _eleHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _eleEarL, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _eleEarR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _eleTrunk, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Huge body', instruction: 'Draw a giant oval for the elephant\'s body.',
          practicePrompt: 'Try the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _eleHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _eleEarL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _eleEarR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _eleTrunk, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _eleBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Sturdy legs', instruction: 'Add four big legs to support your elephant.',
          practicePrompt: 'Add the legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _eleHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleTrunk, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleLegs, duration: Duration(milliseconds: 1000), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 6, title: 'Tail and eye', instruction: 'Finish your elephant with a small tail and a friendly eye.',
          practicePrompt: 'Add the tail and eye!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _eleHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleTrunk, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleLegs, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _eleTail, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _eleEye, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 100)),
          ]),
        ),
      ],
    ),

    // --- NATURE ---
    Lesson(
      id: 'tree',
      title: 'How to Draw a Tree',
      categoryId: 'nature',
      description: 'Draw a tall, strong tree with a thick trunk and many leaves.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 5,
      sortOrder: 1,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_067.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'The trunk', instruction: 'Draw two tall vertical lines for the trunk.',
          practicePrompt: 'Add the trunk!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _treeTrunk, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Main branches', instruction: 'Draw a few large "V" shapes at the top of the trunk.',
          practicePrompt: 'Add the branches!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _treeTrunk, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _treeBranch1, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _treeBranch2, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Tree crown', instruction: 'Draw a large, fluffy cloud shape around all the branches.',
          practicePrompt: 'Draw the crown!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _treeTrunk, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _treeBranch1, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _treeBranch2, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _treeCrown, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Apples', instruction: 'Add some round red apples to your tree!',
          practicePrompt: 'Add the apples!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _treeTrunk, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _treeBranch1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _treeBranch2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _treeCrown, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _treeApples, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'flower',
      title: 'How to Draw a Flower',
      categoryId: 'nature',
      description: 'Create a beautiful blooming flower starting with just a simple circle.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 4,
      sortOrder: 2,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_047.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Flower center', instruction: 'Draw a small circle in the middle of your page.',
          practicePrompt: 'Draw the center!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _flowerCenter, duration: Duration(seconds: 1))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Petals', instruction: 'Draw petals all around the center circle.',
          practicePrompt: 'Add the petals!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _flowerCenter, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _flowerPetal1, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _flowerPetal2, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _flowerPetal3, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _flowerPetal4, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 50)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Stem and leaves', instruction: 'Draw a long, thin line going down and add leaves.',
          practicePrompt: 'Add the stem and leaves!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _flowerCenter, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _flowerPetal1, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _flowerPetal2, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _flowerPetal3, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _flowerPetal4, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _flowerStem, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _flowerLeaf, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Ground', instruction: 'Add some grass at the bottom for your flower to grow on.',
          practicePrompt: 'Draw the ground!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _flowerCenter, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerPetal1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerPetal2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerPetal3, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerPetal4, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerStem, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerLeaf, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _flowerGround, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'sun_lesson',
      title: 'How to Draw the Sun',
      categoryId: 'nature',
      description: 'Brighten your day by learning how to draw a shining, happy sun.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 3,
      sortOrder: 3,
      thumbnailAsset: 'assets/illustrations/sun.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Sun circle', instruction: 'Draw a perfect circle in the middle.',
          practicePrompt: 'Draw the circle!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _sunCircle, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Sun rays', instruction: 'Draw many straight lines pointing out from the circle.',
          practicePrompt: 'Add the rays!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _sunCircle, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _sunRay1, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay2, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay3, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay4, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay5, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay6, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay7, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
            const DemonstrationStroke(points: _sunRay8, duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Happy face', instruction: 'Add two eyes and a big smile to your sun.',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _sunCircle, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay1, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay2, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay3, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay4, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay5, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay6, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay7, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunRay8, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _sunEyes, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _sunSmile, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Cloud companion', instruction: 'Draw a fluffy cloud next to your happy sun.',
          practicePrompt: 'Add a cloud!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _sunCircle, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay3, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay4, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay5, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay6, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay7, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunRay8, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunEyes, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _sunSmile, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _cloudBody, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),

    // --- VEHICLES ---
    Lesson(
      id: 'car_lesson',
      title: 'How to Draw a Car',
      categoryId: 'vehicles',
      description: 'From wheels to windows, learn how to draw a cool car ready for the road.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 7,
      sortOrder: 1,
      thumbnailAsset: 'assets/illustrations/car.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Main body', instruction: 'Draw a long rectangle for the bottom of the car.',
          practicePrompt: 'Draw the body!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _carBottom, duration: Duration(seconds: 1))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'The roof', instruction: 'Draw the upper part of the car.',
          practicePrompt: 'Add the roof!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _carBottom, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _carTop, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Wheels', instruction: 'Draw two circles at the bottom of the car.',
          practicePrompt: 'Add the wheels!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _carBottom, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _carTop, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _carWheel1, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _carWheel2, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Details', instruction: 'Add a large window and a bright headlight!',
          practicePrompt: 'Add the details!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _carBottom, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _carTop, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _carWheel1, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _carWheel2, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _carWindow, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _carLight, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 100)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'rocket_lesson',
      title: 'How to Draw a Rocket',
      categoryId: 'vehicles',
      description: 'Blast off! Learn to draw a powerful rocket ship heading for the stars.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 9,
      sortOrder: 2,
      thumbnailAsset: 'assets/illustrations/rocket.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Rocket body', instruction: 'Draw a tall, thin rectangle standing up.',
          practicePrompt: 'Draw the body!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _rocketBody, duration: Duration(seconds: 1))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Nose and fins', instruction: 'Add the cone on top and the fins at the bottom.',
          practicePrompt: 'Add the nose and fins!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _rocketBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _rocketNose, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _rocketFinL, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _rocketFinR, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 50)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Details and fire', instruction: 'Add the window and the fire coming out of the engine.',
          practicePrompt: 'Add the details!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _rocketBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _rocketNose, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _rocketFinL, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _rocketFinR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _rocketWindow, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _rocketFlame, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Stars', instruction: 'Draw some bright stars around your rocket!',
          practicePrompt: 'Add some stars!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _rocketBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketNose, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketFinL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketFinR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketWindow, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketFlame, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _rocketStars, duration: Duration(milliseconds: 1000), delay: Duration(milliseconds: 300)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'boat',
      title: 'How to Draw a Boat',
      categoryId: 'vehicles',
      description: 'Set sail by learning how to draw a classic sailboat on the ocean waves.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 6,
      sortOrder: 3,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_050.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'The hull', instruction: 'Draw the bottom of the boat.',
          practicePrompt: 'Draw the hull!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _boatHull, duration: Duration(seconds: 1))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'The deck', instruction: 'Add the top flat part of the boat.',
          practicePrompt: 'Add the deck!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _boatHull, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _boatDeck, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'The mast and sail', instruction: 'Draw a tall mast and a big sail.',
          practicePrompt: 'Add the mast and sail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _boatHull, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _boatDeck, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _boatMast, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _boatSail, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Details and waves', instruction: 'Add a window to the boat and some waves in the water!',
          practicePrompt: 'Add the details!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _boatHull, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _boatDeck, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _boatMast, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _boatSail, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _boatWindow, duration: Duration(milliseconds: 400), delay: Duration(milliseconds: 100)),
            const DemonstrationStroke(points: _waterWaves, duration: Duration(milliseconds: 1000), delay: Duration(milliseconds: 300)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'monkey',
      title: 'How to Draw a Monkey',
      categoryId: 'animals',
      description: 'Draw a playful monkey with big ears and a long, curly tail.',
      difficulty: LessonDifficulty.medium,
      estimatedMinutes: 8,
      sortOrder: 5,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_002.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Draw the head', instruction: 'Draw a large circle for the monkey\'s head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _monkeyHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Big ears', instruction: 'Draw two large semi-circles on the sides for ears.',
          practicePrompt: 'Add the ears!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _monkeyHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _monkeyEarL, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _monkeyEarR, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Face shape', instruction: 'Draw a heart-like shape inside the circle for the face.',
          practicePrompt: 'Draw the face shape!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _monkeyHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _monkeyEarL, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _monkeyEarR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _monkeyFace, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Face details', instruction: 'Add two eyes and a little nose with a smile.',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _monkeyHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _monkeyEarL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _monkeyEarR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _monkeyFace, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _monkeyFeatures, duration: Duration(seconds: 1), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Round body', instruction: 'Draw a large oval under the head for the monkey\'s tummy.',
          practicePrompt: 'Add the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _monkeyHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyFace, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyFeatures, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 6, title: 'Curly tail', instruction: 'Finish with a long, curly line for the monkey\'s tail.',
          practicePrompt: 'Add the tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _monkeyHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyFace, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyFeatures, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _monkeyTail, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'fish',
      title: 'How to Draw a Fish',
      categoryId: 'animals',
      description: 'Create a happy fish swimming in the sea with simple curves.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 5,
      sortOrder: 6,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_003.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Fishy body', instruction: 'Draw a wide, football shape for the fish\'s body.',
          practicePrompt: 'Add the body!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _fishBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Swishy tail', instruction: 'Draw a triangle at the back for a swishy tail.',
          practicePrompt: 'Add the tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _fishBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _fishTail, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Fins', instruction: 'Add two small triangles on the top and bottom for fins.',
          practicePrompt: 'Add the fins!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _fishBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _fishTail, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _fishFins, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Round eye', instruction: 'Add a little circle for the fish\'s eye.',
          practicePrompt: 'Draw the eye!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _fishBody, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _fishTail, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _fishFins, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _fishEye, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Bubbles', instruction: 'Add some happy bubbles in front of your fish!',
          practicePrompt: 'Draw some bubbles!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _fishBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _fishTail, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _fishFins, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _fishEye, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _fishBubbles, duration: Duration(seconds: 1), delay: Duration(milliseconds: 300)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'bird',
      title: 'How to Draw a Bird',
      categoryId: 'animals',
      description: 'Learn to draw a cute little bird perched and ready to sing.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 6,
      sortOrder: 7,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_004.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Bird body', instruction: 'Draw a nice round oval for the bird\'s body.',
          practicePrompt: 'Add the body!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _birdBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Pointy beak', instruction: 'Draw a little triangle on the side for the beak.',
          practicePrompt: 'Add the beak!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _birdBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _birdBeak, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Folded wing', instruction: 'Draw a smaller curve inside for the bird\'s wing.',
          practicePrompt: 'Draw the wing!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _birdBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _birdBeak, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _birdWing, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Little tail', instruction: 'Add a few lines at the back for the tail feathers.',
          practicePrompt: 'Add the tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _birdBody, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _birdBeak, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _birdWing, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _birdTail, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Birdy legs', instruction: 'Finish with two little lines for legs.',
          practicePrompt: 'Add the legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _birdBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _birdBeak, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _birdWing, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _birdTail, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _birdLegs, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'bunny',
      title: 'How to Draw a Bunny',
      categoryId: 'animals',
      description: 'Draw a soft bunny with long ears and a fluffy tail.',
      difficulty: LessonDifficulty.medium,
      estimatedMinutes: 7,
      sortOrder: 8,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_009.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Bunny head', instruction: 'Draw a medium circle for the bunny\'s head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _bunnyHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Long ears', instruction: 'Draw two very long ovals on top for ears.',
          practicePrompt: 'Add the ears!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bunnyHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _bunnyEarL, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
            const DemonstrationStroke(points: _bunnyEarR, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 100)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Bunny face', instruction: 'Add eyes, a little nose, and some whiskers!',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bunnyHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _bunnyEarL, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _bunnyEarR, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _bunnyFace, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Big body', instruction: 'Draw a larger oval attached to the head for the bunny\'s body.',
          practicePrompt: 'Add the body!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bunnyHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bunnyEarL, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bunnyEarR, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bunnyFace, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bunnyBody, duration: Duration(seconds: 2), delay: Duration(milliseconds: 300)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Fluffy tail', instruction: 'Finish with a small, round fluffy tail!',
          practicePrompt: 'Add the tail!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bunnyHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _bunnyEarL, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _bunnyEarR, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _bunnyFace, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _bunnyBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _bunnyTail, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'frog',
      title: 'How to Draw a Frog',
      categoryId: 'animals',
      description: 'Draw a happy frog ready to hop into a pond.',
      difficulty: LessonDifficulty.medium,
      estimatedMinutes: 8,
      sortOrder: 9,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_079.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Wide head', instruction: 'Draw a wide oval for the frog\'s head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _frogHead, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Bumpy eyes', instruction: 'Draw two big circles on top for peeking eyes.',
          practicePrompt: 'Add the eyes!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _frogHead, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _frogEyes, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Wide mouth', instruction: 'Draw a big, happy curved line for the mouth.',
          practicePrompt: 'Draw the mouth!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _frogHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _frogEyes, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _frogMouth, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Front legs', instruction: 'Draw two straight legs coming down from the head.',
          practicePrompt: 'Add front legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _frogHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _frogEyes, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _frogMouth, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _frogLegsFront, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Hopping legs', instruction: 'Finish with big, powerful back legs for hopping!',
          practicePrompt: 'Add back legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _frogHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _frogEyes, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _frogMouth, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _frogLegsFront, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _frogLegsBack, duration: Duration(seconds: 1), delay: Duration(milliseconds: 300)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'ladybug',
      title: 'How to Draw a Ladybug',
      categoryId: 'nature',
      description: 'Draw a cute little ladybug with its famous lucky spots.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 5,
      sortOrder: 4,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_026.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Round body', instruction: 'Draw a large circle for the ladybug\'s body.',
          practicePrompt: 'Add the body!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _ladybugBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Little head', instruction: 'Draw a small semi-circle at the top for the head.',
          practicePrompt: 'Add the head!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _ladybugBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _ladybugHead, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Middle line', instruction: 'Draw a straight line down the middle for the wings.',
          practicePrompt: 'Draw the line!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _ladybugBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _ladybugHead, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _ladybugSplit, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Lucky spots', instruction: 'Add some small circles on the wings for spots.',
          practicePrompt: 'Add the spots!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _ladybugBody, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _ladybugHead, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _ladybugSplit, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _ladybugSpots, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 5, title: 'Crawly legs', instruction: 'Finish with six little legs on the sides.',
          practicePrompt: 'Add the legs!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _ladybugBody, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _ladybugHead, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _ladybugSplit, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _ladybugSpots, duration: Duration(milliseconds: 1)),
            const DemonstrationStroke(points: _ladybugLegs, duration: Duration(seconds: 1), delay: Duration(milliseconds: 300)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'cherries',
      title: 'How to Draw Cherries',
      categoryId: 'nature',
      description: 'Draw a pair of sweet red cherries hanging from a stem.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 4,
      sortOrder: 5,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_022.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Two circles', instruction: 'Draw two round circles next to each other.',
          practicePrompt: 'Add the cherries!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _cherriesBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Long stems', instruction: 'Draw two long lines that meet at the top.',
          practicePrompt: 'Add the stems!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _cherriesBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _cherriesStems, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Big leaf', instruction: 'Finish with a green leaf at the top of the stems.',
          practicePrompt: 'Add the leaf!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _cherriesBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _cherriesStems, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _cherriesLeaf, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'moon',
      title: 'How to Draw the Moon',
      categoryId: 'nature',
      description: 'Draw a peaceful crescent moon watching over the night.',
      difficulty: LessonDifficulty.easy,
      estimatedMinutes: 4,
      sortOrder: 6,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_048.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Moon shape', instruction: 'Draw a large "C" shape for the moon.',
          practicePrompt: 'Add the moon!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _moonBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Sleeping face', instruction: 'Add a little eye and a gentle smile.',
          practicePrompt: 'Draw the face!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _moonBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _moonFace, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Twinkling stars', instruction: 'Draw some tiny stars around the moon.',
          practicePrompt: 'Add the stars!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _moonBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _moonFace, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _moonStars, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'balloon',
      title: 'How to Draw a Balloon',
      categoryId: 'vehicles',
      description: 'Draw a colorful hot air balloon floating high in the sky.',
      difficulty: LessonDifficulty.medium,
      estimatedMinutes: 7,
      sortOrder: 4,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_064.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Large balloon', instruction: 'Draw a big, upside-down lightbulb shape.',
          practicePrompt: 'Add the balloon!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _balloonBody, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'Connecting lines', instruction: 'Draw four lines coming down from the balloon.',
          practicePrompt: 'Add the lines!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _balloonBody, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _balloonLines, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'The basket', instruction: 'Draw a square basket at the bottom of the lines.',
          practicePrompt: 'Add the basket!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _balloonBody, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _balloonLines, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _balloonBasket, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'Balloon pattern', instruction: 'Finish with some stripes or patterns on the balloon.',
          practicePrompt: 'Add patterns!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _balloonBody, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _balloonLines, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _balloonBasket, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _balloonPattern, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
    Lesson(
      id: 'bicycle',
      title: 'How to Draw a Bicycle',
      categoryId: 'vehicles',
      description: 'Learn to draw a bicycle with two round wheels and a strong frame.',
      difficulty: LessonDifficulty.medium,
      estimatedMinutes: 9,
      sortOrder: 5,
      thumbnailAsset: 'assets/BGImageHardLarge/BGImageHard_065.png',
      steps: [
        LessonStep(
          stepNumber: 1, title: 'Two wheels', instruction: 'Draw two round circles for the wheels.',
          practicePrompt: 'Add the wheels!',
          demonstration: StepDemonstration(strokes: [const DemonstrationStroke(points: _bikeWheels, duration: Duration(seconds: 2))]),
        ),
        LessonStep(
          stepNumber: 2, title: 'The frame', instruction: 'Draw triangles connecting the wheels for the frame.',
          practicePrompt: 'Add the frame!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bikeWheels, duration: Duration(milliseconds: 10)),
            const DemonstrationStroke(points: _bikeFrame, duration: Duration(seconds: 1), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 3, title: 'Handlebars', instruction: 'Add a T-shape at the front for steering.',
          practicePrompt: 'Add handlebars!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bikeWheels, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _bikeFrame, duration: Duration(milliseconds: 5)),
            const DemonstrationStroke(points: _bikeHandlebars, duration: Duration(milliseconds: 800), delay: Duration(milliseconds: 200)),
          ]),
        ),
        LessonStep(
          stepNumber: 4, title: 'The seat', instruction: 'Finish with a small triangle on top for the seat.',
          practicePrompt: 'Add the seat!',
          demonstration: StepDemonstration(strokes: [
            const DemonstrationStroke(points: _bikeWheels, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bikeFrame, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bikeHandlebars, duration: Duration(milliseconds: 2)),
            const DemonstrationStroke(points: _bikeSeat, duration: Duration(milliseconds: 600), delay: Duration(milliseconds: 200)),
          ]),
        ),
      ],
    ),
  ];

  static List<LessonCategory> getCategories() {
    return List<LessonCategory>.from(_categories)
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  static List<Lesson> getLessonsForCategory(String categoryId) {
    return _lessons
        .where((l) => l.categoryId == categoryId)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  static Lesson? getLessonById(String lessonId) {
    try {
      return _lessons.firstWhere((l) => l.id == lessonId);
    } catch (_) {
      return null;
    }
  }

  static List<Lesson> getAllLessons() {
    return List<Lesson>.from(_lessons)..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }
}
