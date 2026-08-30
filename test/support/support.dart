/// ETS-12 testing infrastructure — shared test utilities.
///
/// Import this single barrel when a feature/architecture test needs the
/// reusable fakes, the test container, or the Hive harness. Feature
/// milestones build on these instead of re-declaring their own copies.
library;

export 'hive_test_harness.dart';
export 'service_fakes.dart';
export 'test_container.dart';
export 'localization_support.dart';
