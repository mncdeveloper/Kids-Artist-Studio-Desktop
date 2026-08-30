import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kids_draw_pro/core/constants/hive_box_names.dart';
import 'package:kids_draw_pro/core/services/hive_initializer.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    // HiveInitializer.initialize() calls Hive.initFlutter(), which needs the
    // path_provider plugin — unavailable in unit tests. The composable parts
    // (registerAdapters / openBoxes) are driven here against a temp directory
    // instead; initialize() itself runs in the real app bootstrap.
    tempDir = await Directory.systemTemp.createTemp('kids_draw_pro_hive_init');
    Hive.init(tempDir.path);
  });

  tearDownAll(() async {
    await Hive.close();
    await Hive.deleteFromDisk();
    await tempDir.delete(recursive: true);
  });

  test('registerAdapters registers every feature adapter', () {
    HiveInitializer.registerAdapters();
    expect(Hive.isAdapterRegistered(160), isTrue);
  });

  test('openBoxes opens the app-level box', () async {
    await HiveInitializer.openBoxes();
    expect(Hive.isBoxOpen(HiveBoxNames.appSettings), isTrue);
    expect(Hive.box<dynamic>(HiveBoxNames.appSettings), isA<Box<dynamic>>());
  });

  test('openBoxes is idempotent', () async {
    await HiveInitializer.openBoxes();
    await HiveInitializer.openBoxes();
    expect(Hive.isBoxOpen(HiveBoxNames.appSettings), isTrue);
  });
}
