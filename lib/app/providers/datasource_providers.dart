import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/drawing/infrastructure/datasources/drawing_datasource.dart';
import '../../features/drawing/infrastructure/datasources/hive_drawing_datasource.dart';
import '../../features/gallery/infrastructure/datasources/gallery_datasource.dart';
import '../../features/gallery/infrastructure/datasources/hive_gallery_datasource.dart';
import '../../features/learn/infrastructure/datasources/learn_datasource.dart';
import '../../features/learn/infrastructure/datasources/local_learn_datasource.dart';
import '../../features/settings/infrastructure/datasources/hive_settings_datasource.dart';
import '../../features/settings/infrastructure/datasources/settings_datasource.dart';

/// Composition root — datasource seams (ETS-09).
///
/// One provider per datasource contract, following the ETS-05/ETS-08 DI
/// seam pattern: a plain [Provider] typed to the datasource **interface**
/// with **no default implementation**. Every seam `throw`s
/// [UnimplementedError] until it is satisfied by an override (tests) or
/// by real wiring (feature milestone).
///
/// Dependency direction (frozen, ETS-09):
///
///   UI → Controller → Repository → Datasource → storage
///
/// Datasources are the bottom boundary: only repositories may depend on
/// them, and they never expose Hive internals upward (ETS-06 contract).
///
/// This file is the single composition point for datasource contracts.
///
/// ETS-10 amendment: Studio is a pure facade (no local storage), so the
/// ETS-09 `studioDatasource` seam was removed; the Drawing datasource
/// (ETS-10) was added to close the ETS-09 drawing gap.
abstract final class DatasourceProviders {
  const DatasourceProviders._();

  static final Provider<DrawingDatasource> drawingDatasource =
      Provider<DrawingDatasource>((ref) {
    // Feature-03: The Drawing feature milestone wires its real datasource.
    return const HiveDrawingDatasource();
  });

  static final Provider<GalleryDatasource> galleryDatasource =
      Provider<GalleryDatasource>((ref) {
    // Feature-04: The Gallery feature milestone wires its real datasource.
    return const HiveGalleryDatasource();
  });

  static final Provider<LearnDatasource> learnDatasource =
      Provider<LearnDatasource>((ref) {
    return const LocalLearnDatasource();
  });

  static final Provider<SettingsDatasource> settingsDatasource =
      Provider<SettingsDatasource>((ref) {
    // Feature-01: the Settings feature milestone wires its real datasource.
    return const HiveSettingsDatasource();
  });
}
