import 'package:equatable/equatable.dart';

/// Immutable snapshot of static application metadata surfaced by
/// [AppInfoService].
///
/// Values are read once at startup and are not expected to change while
/// the app is running (the version/build are frozen per build).
class AppInfo extends Equatable {
  const AppInfo({
    required this.appName,
    required this.version,
    required this.buildNumber,
    required this.platformName,
  });

  /// Display name of the app ("Kids Artist Studio").
  final String appName;

  /// Semantic version, e.g. `1.0.1`.
  final String version;

  /// Platform build number, e.g. `1`.
  final String buildNumber;

  /// OS/platform name, e.g. `android`, `ios`, `windows`, `linux`, `macos`,
  /// or `web`.
  final String platformName;

  @override
  List<Object?> get props => [appName, version, buildNumber, platformName];
}

/// Service-layer contract for reading static application metadata.
///
/// ETS-08 service contract — contract only, no implementation. It declares
/// *what* the app needs (name/version/build/platform), not *how* it is
/// obtained. A real implementation is provided later through the
/// `appInfoServiceProvider` seam (ETS-09 Dependency Injection or a feature
/// milestone); until then the provider must be overridden in tests.
///
/// Consumers (e.g. the future Settings "About" section, crash/log context)
/// depend on this interface only, never on a concrete class.
abstract interface class AppInfoService {
  /// Returns the static [AppInfo] for the running app.
  Future<AppInfo> getAppInfo();
}
