import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/services/analytics_service.dart';

/// ETS-11 pattern reference — the analytics service DI seam.
///
/// Proves the exact same contract that the ETS-08 service seams follow:
///
///   1. `AnalyticsService` is an `abstract interface class` (contract)
///      declared in `lib/core/services/`, surfaced through a plain
///      `Provider` seam in `ServiceProviders` with NO default
///      implementation.
///   2. The seam throws [UnimplementedError] until it is overridden —
///      missing wiring fails loudly at first read, never silently.
///   3. Tests inject a fake implementation via `overrideWithValue` (or
///      replace the whole provider via `overrideWith`), and consumers read
///      the service through the provider, never the concrete class.
///
/// No real analytics provider ships in this milestone (contract only, per
/// the approved ETS-11 scope); this establishes the wiring that feature
/// milestones will reuse.

class _FakeAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> recorded = [];

  @override
  Future<void> trackEvent(AnalyticsEvent event) async {
    recorded.add(event);
  }
}

/// A consumer shaped like a real feature consumer: reads the analytics seam
/// through the widget tree and never touches a concrete implementation.
class _AnalyticsHarness extends ConsumerWidget {
  const _AnalyticsHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(ServiceProviders.analyticsService);
    return Scaffold(
      body: Center(
        child: Text(service is _FakeAnalyticsService ? 'wired' : 'other'),
      ),
    );
  }
}

void main() {
  group('analytics provider seam (un-overridden)', () {
    test('analyticsService throws UnimplementedError before an override',
        () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(
        () => container.read(ServiceProviders.analyticsService),
        throwsUnimplementedError,
      );
    });
  });

  group('analytics provider seam (overrideWithValue)', () {
    test('injects a fake AnalyticsService into the container', () async {
      final fake = _FakeAnalyticsService();
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.analyticsService.overrideWithValue(fake),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.analyticsService);
      await service.trackEvent(
        const AnalyticsEvent(name: 'lesson_completed', properties: {'stars': 3}),
      );
      expect(fake.recorded, hasLength(1));
      expect(fake.recorded.single.name, 'lesson_completed');
      expect(fake.recorded.single.properties['stars'], 3);
    });

    test('a consumer tracks events through the overridden service', () async {
      final fake = _FakeAnalyticsService();
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.analyticsService.overrideWithValue(fake),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.analyticsService);
      await service.trackEvent(const AnalyticsEvent(name: 'drawing_saved'));
      await service.trackEvent(const AnalyticsEvent(name: 'gallery_opened'));

      expect(
        fake.recorded.map((e) => e.name),
        ['drawing_saved', 'gallery_opened'],
      );
    });
  });

  group('analytics provider seam (overrideWith)', () {
    test('replaces the provider builder entirely', () async {
      final container = ProviderContainer(
        overrides: [
          ServiceProviders.analyticsService.overrideWith((ref) {
            return _FakeAnalyticsService();
          }),
        ],
      );
      addTearDown(container.dispose);

      final service = container.read(ServiceProviders.analyticsService);
      await service.trackEvent(const AnalyticsEvent(name: 'app_opened'));
      expect(service, isA<_FakeAnalyticsService>());
    });
  });

  group('analytics provider seam (widget tree)', () {
    testWidgets('overridden service is readable through the widget tree',
        (tester) async {
      final fake = _FakeAnalyticsService();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ServiceProviders.analyticsService.overrideWithValue(fake),
          ],
          child: const MaterialApp(home: _AnalyticsHarness()),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('wired'), findsOneWidget);
    });
  });

  group('AnalyticsEvent value object', () {
    test('equals and hash codes follow value semantics', () {
      const a = AnalyticsEvent(name: 'x', properties: {'k': 'v'});
      const b = AnalyticsEvent(name: 'x', properties: {'k': 'v'});
      const c = AnalyticsEvent(name: 'y');

      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
      expect(a, isNot(equals(c)));
    });
  });
}
