import 'package:flutter/painting.dart';

/// Typography tokens.
///
/// **Font sourcing decision:** per PDS-001 §6, fonts are bundled local
/// assets (`assets/fonts/baloo2/`, `assets/fonts/nunito/`), declared as
/// the `Baloo2` / `Nunito` font families in `pubspec.yaml` — not loaded
/// at runtime via the `google_fonts` package, to avoid the font-mismatch
/// issue noted from v1. These tokens reference the bundled family names
/// directly via `fontFamily`.
///
/// Feature and widget code must use these tokens — never call
/// `TextStyle(fontSize: ...)` inline and never reference `GoogleFonts`
/// directly (ETS-02 contract).
abstract final class KdsTypography {
  static const String _display = 'Baloo2';
  static const String _body = 'Nunito';

  // --- Display -------------------------------------------------------
  static const TextStyle displayLarge = TextStyle(
    fontFamily: _display,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 1.15,
  );

  static const TextStyle display = TextStyle(
    fontFamily: _display,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  // --- Headline --------------------------------------------------------
  static const TextStyle headline = TextStyle(
    fontFamily: _display,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  // --- Title -----------------------------------------------------------
  static const TextStyle title = TextStyle(
    fontFamily: _display,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: _display,
    fontSize: 17,
    fontWeight: FontWeight.w500,
    height: 1.3,
  );

  // --- Body --------------------------------------------------------------
  static const TextStyle body = TextStyle(
    fontFamily: _body,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _body,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  // --- Label -----------------------------------------------------------
  static const TextStyle label = TextStyle(
    fontFamily: _body,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  // --- Caption -----------------------------------------------------------
  static const TextStyle caption = TextStyle(
    fontFamily: _body,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.3,
  );
}
