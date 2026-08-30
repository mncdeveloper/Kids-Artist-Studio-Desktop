import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/providers/datasource_providers.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/datasources/settings_datasource.dart';

/// ETS-09 override strategy test.
///
/// Proves that every layer of the dependency graph is overridable through
/// Riverpod, exactly the way feature tests and widget tests will inject
/// fakes:
///
///   1. Repository seam — `overrideWith` (builder) and `overrideWithValue`.
///   2. Datasource seam — `overrideWith`.
///   3. Service seam — reuses the ETS-08 `ServiceProviders` seams.
///   4. Container-level overrides — `ProviderContainer(overrides: [...])`.
///   5. Widget-tree overrides — `ProviderScope(overrides: [...])`.
///
/// A repository may depend on a datasource and a service; the "wired
/// repository" fake below proves the canonical construction shape a
/// feature milestone will use when replacing the seam's
/// `UnimplementedError` body.
class _FakeSettingsDatasource implements SettingsDatasource {
  @override
  Future<AppSettings?> getSettings() async => null;

  @override
  Future<void> putSettings(AppSettings settings) async {}
}

class _FakeAppInfoService implements AppInfoService {
  @override
  Future<AppInfo> getAppInfo() async => const AppInfo(
        appName: 'Kids Artist Studio',
        version: '1.0.1',
        buildNumber: '1',
        platformName: 'android',
      );
}

/// A repository built from its lower-layer seams — the exact wiring a real
/// feature repository constructor will follow.
class _WiredSettingsRepository implements SettingsRepository {
  const _WiredSettingsRepository({
    required this.datasource,
    required this.appInfoService,
  });

  final SettingsDatasource datasource;
  final AppInfoService appInfoService;

  @override
  Future<AppSettings> getSettings() async => AppSettings.defaults();

  @override
  Future<void> resetSettings() async {}

  @override
  Future<void> setHapticsEnabled(bool enabled) async {}

  @override
  Future<void> setLocale(AppLanguage language) async {}

  @override
  Future<void> setOnboardingCompleted(bool completed) async {}

  @override
  Future<void> setSoundEnabled(bool enabled) async {}

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {}

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {}
}

/// Harness that renders the repository the widget tree resolves — used to
/// prove a `ProviderScope` override reaches a `ConsumerWidget`.
class _RepositoryHarness extends ConsumerWidget {
  const _RepositoryHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(RepositoryProviders.settingsRepository);
    return Text(repository is _WiredSettingsRepository ? 'wired' : 'other');
  }
}

void main() {
  group('repository override', () {
    test('overrideWith supplies a repository builder', () {
      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.settingsDatasource.overrideWithValue(
            _FakeSettingsDatasource(),
          ),
          ServiceProviders.appInfoService.overrideWithValue(
            _FakeAppInfoService(),
          ),
          RepositoryProviders.settingsRepository.overrideWith(
            (ref) => _WiredSettingsRepository(
              datasource: ref.read(DatasourceProviders.settingsDatasource),
              appInfoService: ref.read(ServiceProviders.appInfoService),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final repository = container.read(RepositoryProviders.settingsRepository);
      expect(repository, isA<_WiredSettingsRepository>());

      final wired = repository as _WiredSettingsRepository;
      expect(wired.datasource, isA<_FakeSettingsDatasource>());
      expect(wired.appInfoService, isA<_FakeAppInfoService>());
    });

    test('overrideWithValue supplies a repository instance', () {
      final repository = _WiredSettingsRepository(
        datasource: _FakeSettingsDatasource(),
        appInfoService: _FakeAppInfoService(),
      );
      final container = ProviderContainer(
        overrides: [
          RepositoryProviders.settingsRepository.overrideWithValue(repository),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(RepositoryProviders.settingsRepository),
        same(repository),
      );
    });
  });

  group('datasource override', () {
    test('overrideWith supplies a datasource builder', () {
      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.settingsDatasource.overrideWith(
            (ref) => _FakeSettingsDatasource(),
          ),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(DatasourceProviders.settingsDatasource),
        isA<_FakeSettingsDatasource>(),
      );
    });

    test('overrideWithValue supplies a datasource instance', () {
      final datasource = _FakeSettingsDatasource();
      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.settingsDatasource.overrideWithValue(datasource),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(DatasourceProviders.settingsDatasource),
        same(datasource),
      );
    });
  });

  group('service override (ETS-08 seams)', () {
    test('service seams remain overridable via ServiceProviders', () {
      final appInfo = _FakeAppInfoService();
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.appInfoService.overrideWithValue(appInfo),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(ServiceProviders.appInfoService), same(appInfo));
    });
  });

  group('container-level override (full stack)', () {
    test('datasource + service + repository resolve through one container',
        () async {
      final datasource = _FakeSettingsDatasource();
      final appInfo = _FakeAppInfoService();

      final container = ProviderContainer(
        overrides: [
          DatasourceProviders.settingsDatasource.overrideWithValue(datasource),
          ServiceProviders.appInfoService.overrideWithValue(appInfo),
          RepositoryProviders.settingsRepository.overrideWith(
            (ref) => _WiredSettingsRepository(
              datasource: ref.read(DatasourceProviders.settingsDatasource),
              appInfoService: ref.read(ServiceProviders.appInfoService),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final repository = container.read(RepositoryProviders.settingsRepository);
      expect(repository, isA<_WiredSettingsRepository>());

      final wired = repository as _WiredSettingsRepository;
      expect(wired.datasource, same(datasource));
      expect(wired.appInfoService, same(appInfo));

      final info = await wired.appInfoService.getAppInfo();
      expect(info.appName, 'Kids Artist Studio');
    });
  });

  group('widget-tree override', () {
    testWidgets('ProviderScope overrides reach the widget tree',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            DatasourceProviders.settingsDatasource.overrideWithValue(
              _FakeSettingsDatasource(),
            ),
            ServiceProviders.appInfoService.overrideWithValue(
              _FakeAppInfoService(),
            ),
            RepositoryProviders.settingsRepository.overrideWith(
              (ref) => _WiredSettingsRepository(
                datasource: ref.read(DatasourceProviders.settingsDatasource),
                appInfoService: ref.read(ServiceProviders.appInfoService),
              ),
            ),
          ],
          child: const MaterialApp(home: Scaffold(body: _RepositoryHarness())),
        ),
      );

      expect(find.text('wired'), findsOneWidget);
    });
  });
}
