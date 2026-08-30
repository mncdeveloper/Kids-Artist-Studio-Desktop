import 'package:equatable/equatable.dart';

import '../../core/errors/failure.dart';

/// A sealed representation of the lifecycle of an asynchronous unit of work
/// (typically a repository call) inside a Riverpod [Notifier].
///
/// ETS-05 state-management contract: every feature controller that surfaces
/// async data (loads from a repository, retries, etc.) must expose a
/// [Notifier] whose state is a `ViewState<T>`. Widgets render the four
/// variants with an exhaustive [when]/[map] — no raw `Object` errors cross
/// into the UI, and no `null`-checking of "is it loading yet?" happens in
/// widgets.
///
/// Variants:
///   [ViewIdle]    — nothing has been requested yet (initial state).
///   [ViewLoading] — a request is in flight.
///   [ViewSuccess] — the request completed with typed [ViewSuccess.data].
///   [ViewFailure] — the request failed with a typed [Failure].
///
/// Errors are typed to [Failure] (never raw exceptions) per the
/// Clean Architecture error-handling contract — see
/// `core/errors/failure.dart` and `core/exceptions/app_exception.dart`.
sealed class ViewState<T> extends Equatable {
  const ViewState();

  /// True when the state is [ViewIdle].
  bool get isIdle => this is ViewIdle<T>;

  /// True when the state is [ViewLoading].
  bool get isLoading => this is ViewLoading<T>;

  /// True when the state is [ViewSuccess] (data is available).
  bool get hasData => this is ViewSuccess<T>;

  /// True when the state is [ViewFailure].
  bool get hasError => this is ViewFailure<T>;

  /// The successful payload, or `null` unless [hasData].
  T? get dataOrNull => switch (this) {
        ViewSuccess<T>(:final data) => data,
        _ => null,
      };

  /// The failure, or `null` unless [hasError].
  Failure? get failureOrNull => switch (this) {
        ViewFailure<T>(:final failure) => failure,
        _ => null,
      };

  const factory ViewState.idle() = ViewIdle<T>;

  const factory ViewState.loading() = ViewLoading<T>;

  const factory ViewState.success(T data) = ViewSuccess<T>;

  const factory ViewState.failure(Failure failure) = ViewFailure<T>;

  /// Runs [body] (typically a repository call) and maps its outcome to a
  /// [ViewState]:
  ///   - success        -> [ViewSuccess] with the returned value
  ///   - thrown [Failure] -> [ViewFailure] carrying that same failure
  ///   - anything else  -> [ViewFailure] with [UnknownFailure]
  ///
  /// This is the single canonical error-boundary between a controller and
  /// its repository, so every controller maps failures identically. Raw
  /// exceptions never leak to the UI.
  static Future<ViewState<T>> guard<T>(Future<T> Function() body) async {
    try {
      return ViewState.success(await body());
    } on Failure catch (failure) {
      return ViewState.failure(failure);
    } on Object catch (_) {
      return ViewState.failure(const UnknownFailure());
    }
  }

  /// Exhaustively handles every variant. Prefer this over manual `is` checks
  /// in widgets so the compiler enforces that all four states are covered.
  ///
  /// `this` is not type-promotable in Dart, so the receiver is bound to a
  /// local `self` first (locals are promotable).
  R when<R>({
    required R Function(T data) data,
    required R Function() idle,
    required R Function() loading,
    required R Function(Failure failure) failure,
  }) {
    final self = this;
    if (self is ViewIdle<T>) return idle();
    if (self is ViewLoading<T>) return loading();
    if (self is ViewSuccess<T>) return data(self.data);
    if (self is ViewFailure<T>) return failure(self.failure);
    throw StateError('Unknown ViewState variant: $self');
  }

  /// Like [when], but only invokes the handler for the current variant;
  /// unmatched variants fall through to [orElse].
  R maybeWhen<R>({
    R Function(T data)? data,
    R Function()? idle,
    R Function()? loading,
    R Function(Failure failure)? failure,
    required R Function() orElse,
  }) {
    final self = this;
    if (self is ViewIdle<T>) return idle?.call() ?? orElse();
    if (self is ViewLoading<T>) return loading?.call() ?? orElse();
    if (self is ViewSuccess<T>) return data?.call(self.data) ?? orElse();
    if (self is ViewFailure<T>) return failure?.call(self.failure) ?? orElse();
    throw StateError('Unknown ViewState variant: $self');
  }

  /// Exhaustively handles every variant, passing the full state object to
  /// each handler (e.g. to inspect a [ViewFailure.failure] alongside the
  /// generic [T]).
  R map<R>({
    required R Function(ViewIdle<T> state) idle,
    required R Function(ViewLoading<T> state) loading,
    required R Function(ViewSuccess<T> state) success,
    required R Function(ViewFailure<T> state) failure,
  }) {
    final self = this;
    if (self is ViewIdle<T>) return idle(self);
    if (self is ViewLoading<T>) return loading(self);
    if (self is ViewSuccess<T>) return success(self);
    if (self is ViewFailure<T>) return failure(self);
    throw StateError('Unknown ViewState variant: $self');
  }

  /// Like [map], but unmatched variants fall through to [orElse].
  R maybeMap<R>({
    R Function(ViewIdle<T> state)? idle,
    R Function(ViewLoading<T> state)? loading,
    R Function(ViewSuccess<T> state)? success,
    R Function(ViewFailure<T> state)? failure,
    required R Function(ViewState<T> state) orElse,
  }) {
    final self = this;
    if (self is ViewIdle<T>) return idle?.call(self) ?? orElse(self);
    if (self is ViewLoading<T>) return loading?.call(self) ?? orElse(self);
    if (self is ViewSuccess<T>) return success?.call(self) ?? orElse(self);
    if (self is ViewFailure<T>) return failure?.call(self) ?? orElse(self);
    throw StateError('Unknown ViewState variant: $self');
  }
}

/// Nothing has been requested yet. The initial state returned from a
/// controller's `build()`.
final class ViewIdle<T> extends ViewState<T> {
  const ViewIdle();

  @override
  List<Object?> get props => const [];
}

/// A request is in flight. Typically shown as an [AppLoadingView].
final class ViewLoading<T> extends ViewState<T> {
  const ViewLoading();

  @override
  List<Object?> get props => const [];
}

/// The request completed with typed [data].
final class ViewSuccess<T> extends ViewState<T> {
  const ViewSuccess(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

/// The request failed with a typed [failure]. Shown as an [AppErrorView]
/// with an optional retry that calls back into the controller.
final class ViewFailure<T> extends ViewState<T> {
  const ViewFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
