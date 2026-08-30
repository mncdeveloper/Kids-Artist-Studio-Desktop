import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/analytics_service.dart';
import '../../core/services/app_info_service.dart';
import '../../core/services/connectivity_service.dart';
import '../../core/services/static_app_info_service.dart';

/// DI seams for the app-level service layer (ETS-08).
///
/// Follows the ETS-05 contract exactly: a plain [Provider] typed to the
/// service **interface** with **no default implementation**. A seam can
/// only be satisfied by an override — `overrideWithValue` in tests, or
/// real wiring in a feature's infrastructure layer (ETS-09 Dependency
/// Injection). Reading an un-overridden seam throws [UnimplementedError],
/// which is intentional: it surfaces missing wiring at the first read
/// instead of silently using a stub.
///
/// Keep every service contract's provider in this file so the wiring
/// surface stays a single, discoverable place.
abstract final class ServiceProviders {
  const ServiceProviders._();

  /// App metadata (name/version/build/platform). Contract:
  /// [AppInfoService].
  static final Provider<AppInfoService> appInfoService =
      Provider<AppInfoService>(
    (ref) => const StaticAppInfoService(),
  );

  /// Network connectivity awareness. Contract: [ConnectivityService].
  static final Provider<ConnectivityService> connectivityService =
      Provider<ConnectivityService>(
    (ref) => throw UnimplementedError(
      'ServiceProviders.connectivityService is not wired — '
      'override it in tests or wire it in ETS-09.',
    ),
  );

  /// Product analytics. Contract: [AnalyticsService].
  ///
  /// ETS-11 — same seam contract as the ETS-08 services above: no default
  /// implementation, satisfied only by an override (tests) or real wiring
  /// in a feature milestone.
  static final Provider<AnalyticsService> analyticsService =
      Provider<AnalyticsService>(
    (ref) => throw UnimplementedError(
      'ServiceProviders.analyticsService is not wired — '
      'override it in tests or wire it in a feature milestone.',
    ),
  );
}
