import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/drawing/domain/repositories/drawing_repository.dart';
import '../../features/drawing/infrastructure/repositories/drawing_repository_impl.dart';
import '../../features/gallery/domain/repositories/gallery_repository.dart';
import '../../features/gallery/infrastructure/repositories/gallery_repository_impl.dart';
import '../../features/learn/domain/repositories/learn_repository.dart';
import '../../features/learn/infrastructure/repositories/learn_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/infrastructure/repositories/settings_repository_impl.dart';
import '../../features/studio/domain/repositories/studio_repository.dart';
import '../../features/studio/infrastructure/repositories/studio_repository_impl.dart';
import 'datasource_providers.dart';
import 'service_providers.dart';

/// Composition root — repository seams (ETS-09).
///
/// One provider per repository contract, following the ETS-05/ETS-08 DI
/// seam pattern: a plain [Provider] typed to the repository **interface**
/// with **no default implementation**. Every seam `throw`s
/// [UnimplementedError] until it is satisfied by an override (tests) or
/// by real wiring (ETS-10 Repository Architecture / feature milestone).
///
/// Dependency direction (frozen, ETS-09):
///
///   UI → Controller → Repository → { Datasource, Service } → storage
///
/// Repositories may depend on datasources and services — never the other
/// way around, and never on Hive/storage directly. Controllers never
/// touch a datasource or service seam.
///
/// This file is the single composition point for repository contracts;
/// feature milestones replace a seam's `UnimplementedError` body with a
/// real construction wired from the matching datasource/service seams.
abstract final class RepositoryProviders {
  const RepositoryProviders._();

  static final Provider<StudioRepository> studioRepository =
      Provider<StudioRepository>((ref) {
    // Feature-02: the Studio feature milestone wires its real repository
    // from the app info service seam.
    return StudioRepositoryImpl(
      appInfoService: ref.read(ServiceProviders.appInfoService),
    );
  });

  static final Provider<DrawingRepository> drawingRepository =
      Provider<DrawingRepository>((ref) {
    // Feature-03: The Drawing feature milestone wires its real repository
    // from the drawing datasource seam.
    return DrawingRepositoryImpl(
      datasource: ref.read(DatasourceProviders.drawingDatasource),
    );
  });

  static final Provider<GalleryRepository> galleryRepository =
      Provider<GalleryRepository>((ref) {
    // Feature-04: The Gallery feature milestone wires its real repository
    // from the gallery datasource seam.
    return GalleryRepositoryImpl(
      datasource: ref.read(DatasourceProviders.galleryDatasource),
    );
  });

  static final Provider<LearnRepository> learnRepository =
      Provider<LearnRepository>((ref) {
    return LearnRepositoryImpl(
      datasource: ref.read(DatasourceProviders.learnDatasource),
    );
  });

  static final Provider<SettingsRepository> settingsRepository =
      Provider<SettingsRepository>((ref) {
    // Feature-01: the Settings feature milestone wires its real repository
    // from the settings datasource seam.
    return SettingsRepositoryImpl(
      datasource: ref.read(DatasourceProviders.settingsDatasource),
    );
  });
}
