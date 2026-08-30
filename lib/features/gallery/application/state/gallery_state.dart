import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/gallery_item.dart';

/// Presentation state for the Gallery Portfolio (Feature-04).
///
/// Follows the ETS-05 state pattern:
/// - Immutable properties.
/// - Explicit [isLoading] and [error] fields.
/// - Reactive list of [items].
class GalleryState extends Equatable {
  const GalleryState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  /// The list of artworks to display in the grid.
  final List<GalleryItem> items;

  /// True when an initial load or manual refresh is in flight.
  final bool isLoading;

  /// The last failure encountered, if any.
  final Failure? error;

  /// True when the state has a non-null failure.
  bool get hasError => error != null;

  /// Initial state for the gallery.
  factory GalleryState.initial() => const GalleryState(isLoading: true);

  GalleryState copyWith({
    List<GalleryItem>? items,
    bool? isLoading,
    Failure? error,
    bool clearError = false,
  }) {
    return GalleryState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [items, isLoading, error];
}
