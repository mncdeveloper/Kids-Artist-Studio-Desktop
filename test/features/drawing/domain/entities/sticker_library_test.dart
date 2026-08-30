import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/features/drawing/domain/entities/sticker_library.dart';

void main() {
  group('StickerLibrary (Feature-06D)', () {
    test('all starter/content pack stickers are registered', () {
      expect(StickerLibrary.all.length, 140);
    });

    test('every sticker has a unique stable ID', () {
      final ids = StickerLibrary.all.map((s) => s.id).toSet();
      expect(ids.length, 140);
    });

    test('every sticker belongs to a valid pack', () {
      final packIds = StickerLibrary.packs.map((p) => p.id).toSet();
      for (final sticker in StickerLibrary.all) {
        expect(packIds.contains(sticker.packId), isTrue);
      }
    });

    test('pack filtering returns correct results', () {
      expect(StickerLibrary.byPack('starter').length, 40);
      expect(StickerLibrary.byPack('space').length, 20);
      expect(StickerLibrary.byPack('dinosaur').length, 20);
      expect(StickerLibrary.byPack('fantasy').length, 20);
      expect(StickerLibrary.byPack('ocean').length, 20);
      expect(StickerLibrary.byPack('holiday').length, 20);
    });

    test('Starter Pack remains backward compatible', () {
      final puppy = StickerLibrary.findById('stk_puppy');
      expect(puppy?.packId, 'starter');
      expect(puppy?.name, 'Puppy');
    });

    test('packs contain correct metadata', () {
      final holidayPack = StickerLibrary.packs.firstWhere((p) => p.id == 'holiday');
      expect(holidayPack.isUnlocked, isFalse);
      expect(holidayPack.icon, '🎄');
      expect(holidayPack.description, isNotEmpty);
    });
  });
}
