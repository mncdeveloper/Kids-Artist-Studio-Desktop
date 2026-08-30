import 'package:equatable/equatable.dart';

/// A single analytics event to be recorded by [AnalyticsService].
///
/// Mirrors the [AppInfo] value-object shape (ETS-08): an immutable,
/// plain-data carrier that decouples the analytics *abstraction* from any
/// concrete provider's payload format. Feature milestones construct
/// [AnalyticsEvent]s at the call site and pass them to the service seam —
/// they never touch a provider SDK.
class AnalyticsEvent extends Equatable {
  const AnalyticsEvent({required this.name, this.properties = const {}});

  /// Stable, human-readable event name, e.g. `drawing_saved`,
  /// `lesson_completed`, `gallery_opened`.
  final String name;

  /// Optional key/value context attached to the event (strings, numbers,
  /// booleans). Values are app-level facts — never PII; the concrete
  /// provider decides how to map them.
  final Map<String, Object> properties;

  @override
  List<Object?> get props => [name, properties];
}

/// Service-layer contract for product analytics.
///
/// ETS-11 service contract — contract only, no implementation. It declares
/// *what* the app needs (record events with optional context), not *how*
/// they are delivered. A real implementation (e.g. Firebase Analytics,
/// Mixpanel, or a custom offline logger) is provided later through the
/// `analyticsServiceProvider` seam (a feature milestone); until then the
/// provider must be overridden in tests.
///
/// Semantics:
///   - Recording is fire-and-forget from the consumer's perspective — the
///     returned future completes when the event has been accepted, and a
///     failing provider must never crash the calling feature.
///   - The contract carries no session/user identity; identification, if
///     ever needed, is an implementation concern, not an app-level one.
abstract interface class AnalyticsService {
  /// Records [event] asynchronously.
  Future<void> trackEvent(AnalyticsEvent event);
}
