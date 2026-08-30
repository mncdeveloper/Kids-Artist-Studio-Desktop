/// Layering tokens for widgets that stack above normal page content.
///
/// Flutter has no literal CSS-style z-index; these values exist so that
/// relative stacking order (`Stack` children order, `Overlay` entries,
/// route/dialog priority) is documented and consistent in one place
/// rather than decided ad hoc per feature.
abstract final class KdsZIndex {
  static const int fab = 50;
  static const int bottomSheet = 150;
  static const int overlay = 100;
  static const int dialog = 200;
  static const int tooltip = 300;
}
