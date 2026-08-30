import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';

/// Fixed-size spacer built from the KDS spacing scale — use instead of
/// a raw `SizedBox(height/width: <number>)`.
class AuroraSpacer extends StatelessWidget {
  const AuroraSpacer.vertical(this._size, {super.key}) : _horizontal = false;
  const AuroraSpacer.horizontal(this._size, {super.key}) : _horizontal = true;

  final double _size;
  final bool _horizontal;

  static const double xs = KdsSpacing.xs;
  static const double sm = KdsSpacing.sm;
  static const double md = KdsSpacing.md;
  static const double lg = KdsSpacing.lg;
  static const double xl = KdsSpacing.xl;

  @override
  Widget build(BuildContext context) {
    return _horizontal ? SizedBox(width: _size) : SizedBox(height: _size);
  }
}
