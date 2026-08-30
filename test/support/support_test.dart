import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/services/analytics_service.dart';

import 'support.dart';

/// ETS-12 pattern reference — the shared testing infrastructure.
///
/// Proves the reusable test utilities that every subsequent feature test
/// builds on:
///
///   1. [service_fakes.dart] — one fake per app-level service contract,
///      ready to inject through the [ServiceProviders] seams.
///   2. [test_container.dart] — a [ProviderContainer] with every service
///      seam pre-wired to a fake; caller overrides win.
///   3. [hive_test_harness.dart] — isolated temp-dir Hive setup/teardown
///      that the ETS-06 storage pattern tests can reuse.
///
/// Feature milestones import `support.dart` and extend these; they do not
/// re-declare fakes or re-implement the Hive setup.

void main() {
  group('service fakes (ETS-12)', () {
    test('FakeAppInfoService returns the canonical metadata', () async {
      final service = FakeAppInfoService();
      final info = await service.getAppInfo();
      expect(info.appName, 'Kids Artist Studio');
      expect(info.version, '1.0.1');
      expect(info.buildNumber, '1');
      expect(info.platformName, 'android');
    });

    test('FakeConnectivityService reports state and emits transitions',
        () async {
      final service = FakeConnectivityService();
      expect(await service.isOnline, isTrue);

      final changes = <bool>[];
      final subscription = service.connectivityChanges.listen(changes.add);
      addTearDown(subscription.cancel);

      service.setOnline(false);
      await Future<void>.delayed(Duration.zero);
      service.setOnline(true);
      await Future<void>.delayed(Duration.zero);

      expect(changes, [false, true]);
    });

    test('FakeAnalyticsService records events for assertions', () async {
      final service = FakeAnalyticsService();
      await service.trackEvent(const AnalyticsEvent(name: 'lesson_completed'));
      await service.trackEvent(const AnalyticsEvent(name: 'drawing_saved'));

      expect(service.recorded, hasLength(2));
      expect(service.recorded.first.name, 'lesson_completed');
    });
  });

  group('test container (ETS-12)', () {
    test('wires every service seam to a fake by default', () async {
      final container = createTestContainer();

      expect(
        container.read(ServiceProviders.appInfoService),
        isA<FakeAppInfoService>(),
      );
      expect(
        container.read(ServiceProviders.connectivityService),
        isA<FakeConnectivityService>(),
      );
      expect(
        container.read(ServiceProviders.analyticsService),
        isA<FakeAnalyticsService>(),
      );

      final info =
          await container.read(ServiceProviders.appInfoService).getAppInfo();
      expect(info.appName, 'Kids Artist Studio');
    });

    test('caller overrides win over the defaults', () {
      final custom = FakeAnalyticsService();
      final container = createTestContainer(
        overrides: [
          ServiceProviders.analyticsService.overrideWithValue(custom),
        ],
      );

      expect(
        container.read(ServiceProviders.analyticsService),
        same(custom),
      );
    });
  });

  group('hive test harness (ETS-12)', () {
    test('setUpTempHive exposes a real box for the test duration', () async {
      await setUpTempHive();
      addTearDown(tearDownTempHive);

      final box = await Hive.openBox<String>('ets12_harness');
      await box.put('k', 'v');
      expect(box.get('k'), 'v');
      await box.close();
    });

    test('tearDownTempHive cleans the test boxes from disk', () async {
      await setUpTempHive();
      await tearDownTempHive();

      // Hive is closed and its on-disk data deleted; re-opening should work
      // against a clean state.
      await setUpTempHive();
      addTearDown(tearDownTempHive);
      final box = await Hive.openBox<String>('ets12_harness');
      expect(box.get('k'), isNull);
      await box.close();
    });
  });
}
