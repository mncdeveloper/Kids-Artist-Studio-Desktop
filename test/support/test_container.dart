import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';

import 'service_fakes.dart';

/// Creates a [ProviderContainer] with every app-level service seam wired to
/// a fake, ready for controller/feature tests.
///
/// By default all app-level service seams and global repositories
/// (`ServiceProviders.appInfoService`, `connectivityService`,
/// `analyticsService`, `RepositoryProviders.settingsRepository`) are 
/// overridden with their [service_fakes.dart] fakes, so a test only 
/// needs to override what it cares about. Caller overrides win over 
/// the defaults (they are listed last).
///
/// The container is disposed via [addTearDown], so tests should not dispose
/// it themselves.
///
/// Usage:
///   final container = createTestContainer(overrides: [
///     RepositoryProviders.galleryRepository.overrideWithValue(fakeRepo),
///   ]);
ProviderContainer createTestContainer({List<Override> overrides = const []}) {
  final container = ProviderContainer(
    overrides: [
      ServiceProviders.appInfoService
          .overrideWithValue(FakeAppInfoService()),
      ServiceProviders.connectivityService
          .overrideWithValue(FakeConnectivityService()),
      ServiceProviders.analyticsService
          .overrideWithValue(FakeAnalyticsService()),
      RepositoryProviders.settingsRepository
          .overrideWithValue(FakeSettingsRepository()),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  return container;
}
