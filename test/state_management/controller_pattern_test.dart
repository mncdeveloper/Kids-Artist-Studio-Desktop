import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/shared/models/shared_models.dart';

/// ETS-05 pattern reference.
///
/// This file is deliberately NOT a real feature — it proves the canonical
/// state-management pattern that every feature controller must follow:
///
///   1. A controller is a [Notifier] whose state is a `ViewState<T>`.
///   2. It talks ONLY to a repository interface (never a datasource/box).
///   3. Repository calls are wrapped in `ViewState.guard`, which maps
///      [Failure] -> [ViewFailure] and anything else -> [UnknownFailure].
///   4. Tests inject a fake repository via `overrideWithValue`, or replace
///      the controller via `overrideWith`.
///
/// Real feature business logic starts after ETS-12; this only establishes
/// the wiring that feature tests and controllers will reuse.

/// Minimal repository interface — mirrors what a feature `domain/repositories/`
/// interface would look like.
abstract interface class CounterRepository {
  Future<int> fetch();
}

/// Returns 42 immediately.
class _HappyCounterRepository implements CounterRepository {
  @override
  Future<int> fetch() async => 42;
}

/// Always throws a typed [Failure], as a real repository would after
/// catching an [AppException] from its datasource.
class _FailingCounterRepository implements CounterRepository {
  @override
  Future<int> fetch() async =>
      throw const NotFoundFailure(message: 'counter not found');
}

/// Fails on the first call, then succeeds — exercises the retry flow.
class _FlakyCounterRepository implements CounterRepository {
  int _calls = 0;

  @override
  Future<int> fetch() async {
    _calls += 1;
    if (_calls == 1) throw const StorageFailure(message: 'retry me');
    return 42;
  }
}

/// Canonical controller shape: `Notifier<ViewState<T>>`.
class _CounterController extends Notifier<ViewState<int>> {
  @override
  ViewState<int> build() => const ViewState.idle();

  Future<void> load() async {
    state = const ViewState.loading();
    state = await ViewState.guard<int>(
      () => ref.read(counterRepositoryProvider).fetch(),
    );
  }
}

/// Canonical DI seam: a plain [Provider] typed to the repository *interface*,
/// defaulting to an unimplemented stub so it can only be satisfied by an
/// override (real wiring happens in a feature's infrastructure layer, ETS-09).
final counterRepositoryProvider = Provider<CounterRepository>(
  (ref) => throw UnimplementedError('override counterRepositoryProvider in tests'),
);

final counterControllerProvider =
    NotifierProvider<_CounterController, ViewState<int>>(_CounterController.new);

/// Stand-in for a real feature screen: watches the controller and renders
/// every state via the exhaustive [ViewState.when].
class _CounterHarness extends ConsumerWidget {
  const _CounterHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(counterControllerProvider);
    return Scaffold(
      body: Center(
        child: state.when(
          idle: () => const Text('idle'),
          loading: () => const Text('loading'),
          data: (data) => Text('data:$data'),
          failure: (failure) => Text('failure:${failure.message}'),
        ),
      ),
      floatingActionButton: TextButton(
        onPressed: () =>
            unawaited(ref.read(counterControllerProvider.notifier).load()),
        child: const Text('load'),
      ),
    );
  }
}

void main() {
  group('controller pattern (ProviderContainer)', () {
    test('starts idle and reaches ViewSuccess through a repository',
        () async {
      final container = ProviderContainer(
        overrides: [
          counterRepositoryProvider.overrideWithValue(_HappyCounterRepository()),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(counterControllerProvider), const ViewState<int>.idle());

      final controller = container.read(counterControllerProvider.notifier);
      final pending = controller.load();

      // The loading state is set synchronously before the repository returns.
      expect(container.read(counterControllerProvider), const ViewLoading<int>());

      await pending;
      expect(container.read(counterControllerProvider), const ViewSuccess<int>(42));
    });

    test('maps a repository Failure to ViewFailure', () async {
      final container = ProviderContainer(
        overrides: [
          counterRepositoryProvider.overrideWithValue(_FailingCounterRepository()),
        ],
      );
      addTearDown(container.dispose);

      final controller = container.read(counterControllerProvider.notifier);
      await controller.load();

      final state = container.read(counterControllerProvider);
      expect(state, isA<ViewFailure<int>>());
      expect((state as ViewFailure<int>).failure,
          const NotFoundFailure(message: 'counter not found'));
    });

    test('recovers on retry after a failure', () async {
      final container = ProviderContainer(
        overrides: [
          counterRepositoryProvider.overrideWithValue(_FlakyCounterRepository()),
        ],
      );
      addTearDown(container.dispose);

      final controller = container.read(counterControllerProvider.notifier);

      await controller.load();
      expect(container.read(counterControllerProvider), isA<ViewFailure<int>>());

      await controller.load();
      expect(container.read(counterControllerProvider), const ViewSuccess<int>(42));
    });

    test('repository provider must be overridden before use', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // The canonical DI seam has no default implementation, so it can only
      // be satisfied by an override (test) or real wiring (ETS-09).
      expect(() => container.read(counterRepositoryProvider),
          throwsUnimplementedError);
    });
  });

  group('controller pattern (overrides)', () {
    test('controller provider can be swapped entirely via overrideWith',
        () {
      final container = ProviderContainer(
        overrides: [
          counterControllerProvider.overrideWith(_StubCounterController.new),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(counterControllerProvider), const ViewSuccess<int>(7));
    });
  });

  group('controller pattern (widget tree)', () {
    testWidgets('screen renders state transitions through the widget tree',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            counterRepositoryProvider
                .overrideWithValue(_HappyCounterRepository()),
          ],
          child: const MaterialApp(home: _CounterHarness()),
        ),
      );

      expect(find.text('idle'), findsOneWidget);

      await tester.tap(find.text('load'));
      await tester.pumpAndSettle();

      expect(find.text('data:42'), findsOneWidget);
    });
  });
}

/// Alternate controller used only to prove `overrideWith` works at the
/// controller level (e.g. for widget tests that don't want a repository).
/// Must extend the same controller type the provider is parameterized with.
class _StubCounterController extends _CounterController {
  @override
  ViewState<int> build() => const ViewSuccess<int>(7);
}
