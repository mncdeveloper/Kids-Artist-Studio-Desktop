import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

/// Hive test harness (ETS-12).
///
/// Hive is a singleton keyed to a single on-disk location set by [Hive.init],
/// so tests that touch real boxes must run against an isolated temp
/// directory. Call [setUpTempHive] in `setUpAll` and [tearDownTempHive] in
/// `tearDownAll`, exactly like the ETS-06 pattern tests do, without
/// re-implementing the setup each time.
///
/// Note: `Hive.initFlutter()` needs the path_provider plugin (unavailable in
/// unit tests); the harness uses [Hive.init] with a temp path instead — the
/// same approach the existing Hive tests take.
Directory? _tempHiveDir;

/// Initializes Hive against a fresh temp directory.
///
/// Safe to call once per test file. Returns the temp directory (kept for
/// cleanup by [tearDownTempHive]).
Future<Directory> setUpTempHive() async {
  if (_tempHiveDir != null) {
    throw StateError('setUpTempHive called twice — call tearDownTempHive first');
  }
  final dir = await Directory.systemTemp.createTemp('kids_draw_pro_test_hive');
  Hive.init(dir.path);
  _tempHiveDir = dir;
  return dir;
}

/// Closes Hive, deletes all test boxes, and removes the temp directory.
Future<void> tearDownTempHive() async {
  final dir = _tempHiveDir;
  _tempHiveDir = null;
  if (dir == null) {
    throw StateError('tearDownTempHive called without setUpTempHive');
  }
  await Hive.close();
  await Hive.deleteFromDisk();
  await dir.delete(recursive: true);
}

/// Convenience wrapper registering the whole [setUpTempHive]/[tearDownTempHive]
/// pair in the current group.
void useTempHive() {
  setUpAll(setUpTempHive);
  tearDownAll(tearDownTempHive);
}
