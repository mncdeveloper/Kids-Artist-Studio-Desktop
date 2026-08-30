import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers/repository_providers.dart';
import '../../../../app/providers/service_providers.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../shared/models/view_state.dart';
import '../../../gallery/domain/entities/gallery_item.dart';
import '../../../gallery/domain/repositories/gallery_repository.dart';
import '../../../gallery/presentation/controllers/gallery_controller.dart';
import '../../application/state/studio_state.dart';
import '../../domain/entities/studio_greeting.dart';
import '../../domain/repositories/studio_repository.dart';

/// Analytics event names for the Studio feature (Feature-02).
abstract final class StudioAnalyticsEvents {
  static const String studioDashboardViewed = 'studio_dashboard_viewed';
  static const String studioNewDrawingTap = 'studio_new_drawing_tap';
  static const String studioLearnTap = 'studio_learn_tap';
  static const String studioRecentDrawingTap = 'studio_recent_drawing_tap';
}

/// Controller for the Studio dashboard (Feature-02).
///
/// Follows the ETS-05 / Feature-01 (Settings) pattern:
/// - State: [StudioState] (Greeting + Recent Drawings + Loading + Error).
/// - Automatic loading on first build.
/// - Analytics tracking for dashboard entry and interactions.
/// - Repository access via [ViewState.guard].
class StudioController extends Notifier<StudioState> {
  /// Guard against concurrent loads (e.g. automatic build trigger vs manual).
  bool _isFetching = false;

  @override
  StudioState build() {
    // Phase 7D-5E: Watch gallery items to trigger reactive updates in Recent Work
    ref.listen(galleryControllerProvider.select((s) => s.items), (previous, next) {
      if (previous != next) {
        load();
      }
    });

    // Automatically trigger load on first read/build.
    Future.microtask(load);
    return StudioState.initial();
  }

  StudioRepository get _repository =>
      ref.read(RepositoryProviders.studioRepository);

  GalleryRepository get _galleryRepository =>
      ref.read(RepositoryProviders.galleryRepository);

  AnalyticsService get _analytics =>
      ref.read(ServiceProviders.analyticsService);

  /// Fetches the greeting and recent drawings from repositories.
  ///
  /// Wrapped in [ViewState.guard] to ensure all infrastructure failures
  /// are mapped to [Failure] variants (ETS-10).
  Future<void> load() async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      if (!state.isLoading) {
        state = state.copyWith(isLoading: true, error: null);
      }

      // Fetch both greeting and recent drawings in parallel.
      final results = await Future.wait([
        ViewState.guard<StudioGreeting>(() => _repository.getGreeting()),
        ViewState.guard<List<GalleryItem>>(() => _galleryRepository.getRecent(limit: 5, includeDrafts: false)),
      ]);

      final greetingResult = results[0] as ViewState<StudioGreeting>;
      final recentResult = results[1] as ViewState<List<GalleryItem>>;

      // Handle failures: if either fails, we surface the error.
      // In a real app, we might want to show partial data, but following
      // the strict error contract for now.
      if (greetingResult is ViewFailure<StudioGreeting>) {
        state = state.copyWith(isLoading: false, error: greetingResult.failure);
        return;
      }
      if (recentResult is ViewFailure<List<GalleryItem>>) {
        state = state.copyWith(isLoading: false, error: recentResult.failure);
        return;
      }

      state = StudioState(
        greeting: greetingResult.dataOrNull,
        recentDrawings: recentResult.dataOrNull ?? [],
        isLoading: false,
      );

      unawaited(_track(StudioAnalyticsEvents.studioDashboardViewed));
    } finally {
      _isFetching = false;
    }
  }

  /// Records a "new drawing" tap.
  void trackNewDrawingTap() => unawaited(_track(StudioAnalyticsEvents.studioNewDrawingTap));

  /// Records a "learn to draw" tap.
  void trackLearnTap() => unawaited(_track(StudioAnalyticsEvents.studioLearnTap));

  /// Records a tap on a recent drawing.
  void trackRecentDrawingTap(String artworkId) {
    unawaited(_track(
      StudioAnalyticsEvents.studioRecentDrawingTap,
      properties: {'artwork_id': artworkId},
    ));
  }

  /// Records an analytics event fire-and-forget.
  Future<void> _track(String name, {Map<String, Object> properties = const {}}) async {
    try {
      await _analytics.trackEvent(
        AnalyticsEvent(name: name, properties: properties),
      );
    } on Object {
      // Intentionally swallowed: analytics failures are non-critical.
    }
  }
}

/// Provider for the Studio controller.
final studioControllerProvider =
    NotifierProvider<StudioController, StudioState>(
  StudioController.new,
);
