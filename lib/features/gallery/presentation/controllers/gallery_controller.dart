import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers/repository_providers.dart';
import '../../../../app/providers/service_providers.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../shared/models/view_state.dart';
import '../../application/state/gallery_state.dart';
import '../../domain/entities/gallery_item.dart';
import '../../domain/repositories/gallery_repository.dart';

/// Analytics event names for the Gallery feature (Feature-04).
abstract final class GalleryAnalyticsEvents {
  static const String galleryOpened = 'gallery_opened';
  static const String artworkOpened = 'artwork_opened';
  static const String artworkDeleted = 'artwork_deleted';
}

/// Controller for the Gallery feature (Feature-04).
///
/// Manages the artwork list state, including loading, refreshing,
/// and smooth deletions.
class GalleryController extends Notifier<GalleryState> {
  bool _isFetching = false;

  @override
  GalleryState build() {
    // Automatically trigger load on first read.
    Future.microtask(load);
    return GalleryState.initial();
  }

  GalleryRepository get _repository =>
      ref.read(RepositoryProviders.galleryRepository);

  AnalyticsService get _analytics =>
      ref.read(ServiceProviders.analyticsService);

  /// Loads the artwork list from the repository.
  Future<void> load() async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      if (!state.isLoading) {
        state = state.copyWith(isLoading: true, error: null);
      }

      final result = await ViewState.guard<List<GalleryItem>>(
        () => _repository.getItems(includeDrafts: false),
      );

      result.when(
        data: (items) {
          state = GalleryState(items: items, isLoading: false);
          unawaited(_track(GalleryAnalyticsEvents.galleryOpened));
        },
        idle: () => state = state.copyWith(isLoading: false),
        loading: () => state = state.copyWith(isLoading: true),
        failure: (failure) => state = state.copyWith(
          isLoading: false,
          error: failure,
        ),
      );
    } finally {
      _isFetching = false;
    }
  }

  /// Refreshes the gallery list.
  Future<void> refresh() => load();

  /// Deletes an artwork and updates the local state immediately upon success.
  ///
  /// Per user requirement:
  /// 1. Remove item from GalleryState immediately.
  /// 2. Do NOT reload the entire gallery list.
  /// 3. Maintain smooth UI updates using immutable state copyWith.
  Future<void> deleteArtwork(String artworkId) async {
    final result = await ViewState.guard(
      () async {
        await _repository.removeItem(artworkId);
        final drawingRepo = ref.read(RepositoryProviders.drawingRepository);
        // Clean up both possible storage locations
        try { await drawingRepo.deleteStrokes(artworkId); } catch (_) {}
        try { await drawingRepo.deleteDraft(artworkId); } catch (_) {}
      },
    );

    if (result.hasData) {
      // Optimistically/Immediately remove from state after repository success
      // without re-fetching everything.
      final newItems = state.items
          .where((item) => item.artworkId != artworkId)
          .toList();
      
      state = state.copyWith(items: newItems, error: null, clearError: true);
      
      unawaited(_track(
        GalleryAnalyticsEvents.artworkDeleted,
        properties: {'artwork_id': artworkId},
      ));
    } else if (result.hasError) {
      state = state.copyWith(error: result.failureOrNull);
    }
  }

  /// Records that an artwork was opened.
  void trackArtworkOpened(String artworkId) {
    unawaited(_track(
      GalleryAnalyticsEvents.artworkOpened,
      properties: {'artwork_id': artworkId},
    ));
  }

  Future<void> _track(String name, {Map<String, Object> properties = const {}}) async {
    try {
      await _analytics.trackEvent(
        AnalyticsEvent(name: name, properties: properties),
      );
    } on Object {
      // Best-effort analytics
    }
  }
}

/// Provider for the Gallery controller.
final galleryControllerProvider =
    NotifierProvider<GalleryController, GalleryState>(
  GalleryController.new,
);
