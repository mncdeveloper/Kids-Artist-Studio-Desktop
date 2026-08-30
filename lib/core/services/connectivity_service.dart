/// Service-layer contract for network-connectivity awareness.
///
/// ETS-08 service contract — contract only, no implementation. It declares
/// *what* the app needs to know about connectivity (offline-first product,
/// PDS-001), not *how* it is detected. A real implementation (e.g. backed
/// by `connectivity_plus`, not yet on the approved package list) is wired
/// later through the `connectivityServiceProvider` seam.
///
/// Semantics:
///   - `true`  == the device currently has a usable network connection.
///   - `false` == the device is offline.
abstract interface class ConnectivityService {
  /// Whether the device currently has a network connection.
  Future<bool> get isOnline;

  /// Broadcast stream of connectivity changes: emits `true` when the
  /// device goes online and `false` when it goes offline.
  ///
  /// Contract: the current state is *not* replayed on listen — consumers
  /// must read [isOnline] first, then listen for changes.
  Stream<bool> get connectivityChanges;
}
