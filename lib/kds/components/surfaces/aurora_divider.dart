import 'package:flutter/material.dart';

/// Thin horizontal divider using the theme's semantic divider color
/// (sourced from KDS color tokens).
class AuroraDivider extends StatelessWidget {
  const AuroraDivider({this.indent = 0, this.endIndent = 0, super.key});

  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: indent,
      endIndent: endIndent,
      color: Theme.of(context).dividerColor,
    );
  }
}
