import '../../../../core/errors/failure.dart';
import '../entities/studio_greeting.dart';

/// Contract for the Studio feature's data access (ETS-10).
///
///   UI → StudioController → StudioRepository → services
///
/// Wiring rules (frozen): a controller may depend on this repository; the
/// repository may depend on services — never on a datasource (Studio has
/// no local storage — it is a pure facade) and never on Hive directly.
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. Because Studio owns no persisted data, the
/// surface is a single read-only facade method; everything else (greeting
/// copy, ordering, metrics) is derived by the controller/UI.
abstract interface class StudioRepository {
  /// Returns the greeting shown on the Studio dashboard.
  ///
  /// Derives copy from runtime app metadata (e.g. app name via
  /// `AppInfoService`); never persists anything. Throws [StorageFailure]
  /// on unexpected infrastructure errors.
  Future<StudioGreeting> getGreeting();
}
