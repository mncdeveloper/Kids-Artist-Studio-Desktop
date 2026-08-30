/// Spacing scale, in logical pixels (dp), on a 4dp grid.
///
/// Feature and widget code must use these tokens for all padding, gaps,
/// and margins — no hardcoded numeric spacing (MDS-002 §13).
abstract final class KdsSpacing {
  static const double space2 = 2;
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space28 = 28;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;
  static const double space56 = 56;
  static const double space64 = 64;

  /// Semantic aliases over the raw scale above, for the common cases.
  static const double xs = space4;
  static const double sm = space8;
  static const double md = space16;
  static const double lg = space24;
  static const double xl = space32;
  static const double xxl = space48;
}
