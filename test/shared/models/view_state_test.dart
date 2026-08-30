import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/shared/models/shared_models.dart';

void main() {
  group('ViewState constructors', () {
    test('idle factory yields ViewIdle', () {
      const state = ViewState<int>.idle();
      expect(state, const ViewIdle<int>());
      expect(state.isIdle, isTrue);
      expect(state.isLoading, isFalse);
      expect(state.hasData, isFalse);
      expect(state.hasError, isFalse);
    });

    test('loading factory yields ViewLoading', () {
      const state = ViewState<int>.loading();
      expect(state, const ViewLoading<int>());
      expect(state.isLoading, isTrue);
    });

    test('success factory yields ViewSuccess with data', () {
      const state = ViewState<int>.success(42);
      expect(state, const ViewSuccess<int>(42));
      expect(state.hasData, isTrue);
      expect(state.dataOrNull, 42);
    });

    test('failure factory yields ViewFailure with failure', () {
      const failure = StorageFailure(message: 'disk error');
      const state = ViewState<int>.failure(failure);
      expect(state, const ViewFailure<int>(failure));
      expect(state.hasError, isTrue);
      expect(state.failureOrNull, failure);
    });
  });

  group('ViewState equality (Equatable)', () {
    test('identical variants with identical payloads are equal', () {
      expect(const ViewIdle<int>(), const ViewIdle<int>());
      expect(const ViewLoading<int>(), const ViewLoading<int>());
      expect(const ViewSuccess<int>(1), const ViewSuccess<int>(1));
      expect(
        const ViewFailure<int>(UnknownFailure()),
        const ViewFailure<int>(UnknownFailure()),
      );
    });

    test('different payloads are not equal', () {
      expect(const ViewSuccess<int>(1), isNot(const ViewSuccess<int>(2)));
      expect(
        const ViewFailure<int>(NotFoundFailure(message: 'a')),
        isNot(const ViewFailure<int>(NotFoundFailure(message: 'b'))),
      );
    });

    test('different variants or generic types are not equal', () {
      expect(const ViewIdle<int>(), isNot(const ViewLoading<int>()));
      expect(const ViewIdle<int>(), isNot(const ViewIdle<String>()));
    });
  });

  group('ViewState.when', () {
    const state = ViewSuccess<int>(42);

    test('dispatches to the matching handler', () {
      final result = state.when(
        idle: () => 'idle',
        loading: () => 'loading',
        data: (data) => 'data:$data',
        failure: (failure) => 'failure',
      );
      expect(result, 'data:42');
    });

    test('is exhaustive across all variants', () {
      const cases = <ViewState<int>>[
        ViewIdle<int>(),
        ViewLoading<int>(),
        ViewSuccess<int>(1),
        ViewFailure<int>(UnknownFailure()),
      ];
      for (final case_ in cases) {
        expect(
          case_.when(
            idle: () => 'idle',
            loading: () => 'loading',
            data: (data) => 'data:$data',
            failure: (failure) => 'failure',
          ),
          anyOf('idle', 'loading', 'data:1', 'failure'),
        );
      }
    });
  });

  group('ViewState.maybeWhen', () {
    test('handles only the current variant, orElse otherwise', () {
      expect(
        const ViewSuccess<int>(42).maybeWhen(
          data: (data) => 'data:$data',
          orElse: () => 'other',
        ),
        'data:42',
      );
      expect(
        const ViewIdle<int>().maybeWhen(
          data: (data) => 'data:$data',
          orElse: () => 'other',
        ),
        'other',
      );
    });
  });

  group('ViewState.map / maybeMap', () {
    test('map receives the full state object', () {
      const failure = StorageFailure(message: 'boom');
      const state = ViewFailure<int>(failure);
      final result = state.map(
        idle: (s) => 'idle',
        loading: (s) => 'loading',
        success: (s) => 'data:${s.data}',
        failure: (s) => 'failure:${s.failure.message}',
      );
      expect(result, 'failure:boom');
    });

    test('maybeMap falls through to orElse', () {
      final result = const ViewIdle<int>().maybeMap(
        success: (s) => 'data:${s.data}',
        orElse: (s) => 'other',
      );
      expect(result, 'other');
    });
  });

  group('ViewState.guard', () {
    test('maps a successful body to ViewSuccess', () async {
      final state = await ViewState.guard<int>(() async => 42);
      expect(state, const ViewSuccess<int>(42));
    });

    test('maps a thrown Failure to ViewFailure with the same failure',
        () async {
      const failure = NotFoundFailure(message: 'missing');
      final state = await ViewState.guard<int>(() async => throw failure);
      expect(state, const ViewFailure<int>(failure));
    });

    test('maps an unknown error to ViewFailure with UnknownFailure', () async {
      final state = await ViewState.guard<int>(() async => throw StateError('x'));
      expect(state, const ViewFailure<int>(UnknownFailure()));
    });

    test('propagates no raw exception to the caller', () async {
      await expectLater(
        ViewState.guard<int>(() async => throw StateError('x')),
        completes,
      );
    });
  });
}
