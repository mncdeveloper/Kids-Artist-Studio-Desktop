/// Central registry of Hive `typeId` reservations — the adapter schema
/// (ETS-10).
///
/// Every persisted Hive object must be registered with a unique typeId
/// (0–223 reserved for user types) so Hive can serialize it. Reservations
/// are granted **by feature**, leaving gaps for growth within each range.
///
/// Reserved ranges (ETS-10 plan §4):
///   - Drawing:  100–119
///   - Gallery:  120–139
///   - Learn:    140–159
///   - Settings: 160–179
///
/// Concrete object adapters and their typeIds are assigned by the owning
/// feature milestone (generated via `hive_generator`, registered in
/// `core/services/hive_initializer.dart`).
abstract final class HiveTypeIds {
  const HiveTypeIds._();

  /// Drawing feature range start.
  static const int drawingRangeStart = 100;
  /// Drawing feature range end (inclusive).
  static const int drawingRangeEnd = 119;

  /// Gallery feature range start.
  static const int galleryRangeStart = 120;
  /// Gallery feature range end (inclusive).
  static const int galleryRangeEnd = 139;

  /// Learn feature range start.
  static const int learnRangeStart = 140;
  /// Learn feature range end (inclusive).
  static const int learnRangeEnd = 159;

  /// Settings feature range start.
  static const int settingsRangeStart = 160;
  /// Settings feature range end (inclusive).
  static const int settingsRangeEnd = 179;
}
