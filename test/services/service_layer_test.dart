import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/core/services/connectivity_service.dart';

/// ETS-08 pattern reference — the service layer DI seam.
///
/// Proves the contract that every app-level service follows:
///
///   1. A service is an `abstract interface class` (contract) declared in
///      `lib/core/services/`, surfaced through a plain `Provider` seam in
///      `ServiceProviders` with NO default implementation.
///   2. The seam throws [UnimplementedError] until it is overridden —
///      missing wiring fails loudly at first read, never silently.
///   3. Tests inject a fake implementation via `overrideWithValue` (or
///      replace the whole provider via `overrideWith`), and consumers read
///      the service through the provider, never the concrete class.
///
/// Real service implementations ship later (ETS-09 / feature milestones);
/// this establishes the wiring that feature code and tests will reuse.

/// Fixed metadata returned by every fake [AppInfoService] below.
const _fakeAppInfo = AppInfo(
  appName: 'Kids Artist Studio',
  version: '1.0.1',
  buildNumber: '1',
  platformName: 'android',
);

class _FakeAppInfoService implements AppInfoService {
  @override
  Future<AppInfo> getAppInfo() async => _fakeAppInfo;
}

class _FakeConnectivityService implements ConnectivityService {
  final _controller = StreamController<bool>.broadcast();

  bool _online = true;

  @override
  Future<bool> get isOnline async => _online;

  @override
  Stream<bool> get connectivityChanges => _controller.stream;

  void setOnline(bool value) {
    _online = value;
    _controller.add(value);
  }
}

/// A consumer shaped like a real feature consumer: reads the service seam
/// through a derived [Provider] (or directly) and never touches a concrete
/// implementation.
final _appInfoSummaryProvider = FutureProvider<String>(
  (ref) async {
    final info = await ref.read(ServiceProviders.appInfoService).getAppInfo();
    return '${info.appName} ${info.version} (${info.platformName})';
  },
);

class _InfoSummaryHarness extends ConsumerWidget {
  const _InfoSummaryHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(_appInfoSummaryProvider);
    return Scaffold(
      body: Center(
        child: Text(
          switch (summary) {
            AsyncData(:final value) => value,
            _ => 'loading',
          },
        ),
      ),
    );
  }
}

void main() {
  group('service provider seams (wired)', () {
    test('appInfoService returns normally since it is now wired (ETS-09)',
        () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(
        container.read(ServiceProviders.appInfoService),
        isA<AppInfoService>(),
      );
    });

    test('connectivityService throws UnimplementedError before an override',
        () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(
        () => container.read(ServiceProviders.connectivityService),
        throwsUnimplementedError,
      );
    });
  });

  group('service provider seams (overrideWithValue)', () {
    test('injects a fake AppInfoService into the container', () async {
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.appInfoService.overrideWithValue(
            _FakeAppInfoService(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.appInfoService);
      expect(await service.getAppInfo(), _fakeAppInfo);
    });

    test('a derived provider sees the overridden service', () async {
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.appInfoService.overrideWithValue(
            _FakeAppInfoService(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final summary = await container.read(_appInfoSummaryProvider.future);
      expect(summary, 'Kids Artist Studio 1.0.1 (android)');
    });

    test('connectivity service exposes current state and stream changes',
        () async {
      final fake = _FakeConnectivityService();
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.connectivityService.overrideWithValue(fake),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.connectivityService);

      expect(await service.isOnline, isTrue);

      final changes = <bool>[];
      final subscription = service.connectivityChanges.listen(changes.add);
      addTearDown(subscription.cancel);

      fake.setOnline(false);
      await Future<void>.delayed(Duration.zero);

      fake.setOnline(true);
      await Future<void>.delayed(Duration.zero);

      expect(changes, [false, true]);
    });
  });

  group('service provider seams (overrideWith)', () {
    test('replaces the provider builder entirely', () async {
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.appInfoService.overrideWith((ref) {
            return _FakeAppInfoService();
          }),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.appInfoService);
      expect((await service.getAppInfo()).version, '1.0.1');
    });
  });

  group('service provider seams (widget tree)', () {
    testWidgets('overridden service is readable through the widget tree',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ServiceProviders.appInfoService.overrideWithValue(
              _FakeAppInfoService(),
            ),
          ],
          child: const MaterialApp(home: _InfoSummaryHarness()),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Kids Artist Studio 1.0.1 (android)'), findsOneWidget);
    });
  });
}
