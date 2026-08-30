import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../../gallery/domain/entities/gallery_item.dart';
import '../../domain/entities/studio_greeting.dart';

/// Presentation state for the Studio dashboard (Feature-02).
///
/// Follows the ETS-05 state pattern (Feature-01/Settings pattern):
/// - Immutable properties.
/// - Explicit [isLoading] and [error] ([Failure]) fields.
/// - Typed data carrier ([StudioGreeting]).
class StudioState extends Equatable {
  const StudioState({
    this.greeting,
    this.recentDrawings = const [],
    this.isLoading = false,
    this.error,
  });

  /// The greeting model fetched from the repository.
  ///
  /// Null if not yet loaded or if the load failed.
  final StudioGreeting? greeting;

  /// The most recent drawings fetched from the gallery repository.
  final List<GalleryItem> recentDrawings;

  /// True when a greeting fetch is in flight.
  final bool isLoading;

  /// The last failure encountered during loading, if any.
  final Failure? error;

  /// True when the state has a non-null failure.
  bool get hasError => error != null;

  /// Initial state: nothing loaded, but starting in a loading state.
  factory StudioState.initial() => const StudioState(isLoading: true);

  StudioState copyWith({
    StudioGreeting? greeting,
    List<GalleryItem>? recentDrawings,
    bool? isLoading,
    Failure? error,
    bool clearError = false,
  }) {
    return StudioState(
      greeting: greeting ?? this.greeting,
      recentDrawings: recentDrawings ?? this.recentDrawings,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [greeting, recentDrawings, isLoading, error];
}
