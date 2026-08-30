import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Rounded pill-shaped search field with a leading search icon and an
/// optional clear button.
class AuroraSearchField extends StatelessWidget {
  const AuroraSearchField({
    this.controller,
    this.hint = 'Search',
    this.onChanged,
    this.onClear,
    super.key,
  });

  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasText = controller?.text.isNotEmpty ?? false;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: KdsTypography.body.copyWith(color: colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        prefixIcon: Icon(Icons.search, color: colorScheme.onSurface.withValues(alpha: 0.6)),
        suffixIcon: hasText
            ? IconButton(
                icon: Icon(Icons.close, color: colorScheme.onSurface.withValues(alpha: 0.6)),
                onPressed: onClear,
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
        border: OutlineInputBorder(borderRadius: KdsRadius.pillRadius, borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: KdsRadius.pillRadius, borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: KdsRadius.pillRadius,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
    );
  }
}
