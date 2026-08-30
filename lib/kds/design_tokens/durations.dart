/// Animation duration tokens.
///
/// `normal` is kept in sync with `AppConstants.screenTransitionDuration`
/// (250–300ms per MDS-001 §12). Feature and widget code must use these
/// tokens — no hardcoded `Duration` literals.
abstract final class KdsDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration premium = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
}
